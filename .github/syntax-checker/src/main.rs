//! Compile Lua and parse/assemble ASM without executing either language.
#![allow(dead_code)]

use serde_json::Value;
use std::{
    io::{self, Read},
    path::Path,
};

include!(concat!(env!("OUT_DIR"), "/engine_modules.rs"));

// Match the engine's expression grammar, while deferring dynamic symbols.
fn lookup(name: &str) -> Option<u64> {
    if !name.is_empty()
        && name
            .chars()
            .all(|c| c.is_ascii_alphanumeric() || "_.$@".contains(c))
    {
        if name.chars().all(|c| c.is_ascii_hexdigit()) {
            None
        } else {
            Some(0x100000)
        }
    } else {
        None
    }
}

fn pattern(text: &str) -> Result<(), String> {
    if text.split_whitespace().next().is_none() {
        return Err("empty AOB/assert byte pattern".into());
    }
    for byte in text.split_whitespace() {
        if byte != "?" && byte != "??" && !(byte.len() == 2 && u8::from_str_radix(byte, 16).is_ok())
        {
            return Err(format!("invalid AOB/assert byte: {byte}"));
        }
    }
    Ok(())
}

fn statement(line: &autoasm::parser::StmtLine, bitness: u32, depth: usize) -> Result<(), String> {
    use autoasm::{
        assemble,
        expr::{self, BareNumbers},
        parser::{self, DataWidth, Stmt},
        source,
    };
    if depth > 16 {
        return Err("too many nested inline labels".into());
    }
    let address = |text: &str| expr::eval(text, BareNumbers::Hex, &lookup).map(|_| ());
    match &line.stmt {
        Stmt::Asm(text) => assemble::assemble_instr(bitness, 0x100000, text, &lookup).map(|_| ()),
        Stmt::AobScan { pattern: bytes, .. } | Stmt::AobScanModule { pattern: bytes, .. } => {
            pattern(bytes)
        }
        Stmt::AobScanRegion {
            start,
            stop,
            pattern: bytes,
            ..
        } => {
            address(start)?;
            address(stop)?;
            pattern(bytes)
        }
        Stmt::Assert { addr, bytes } => {
            address(addr)?;
            pattern(bytes)
        }
        Stmt::Alloc { size, near, .. } => {
            if expr::eval(size, BareNumbers::Decimal, &lookup)? == 0 {
                return Err("alloc size must be positive".into());
            }
            if let Some(near) = near {
                address(near)?;
            }
            Ok(())
        }
        Stmt::ReadMem { addr, size } => {
            address(addr)?;
            expr::eval(size, BareNumbers::Decimal, &lookup).map(|_| ())
        }
        Stmt::Align { align, fill } => {
            address(align)?;
            address(fill)
        }
        Stmt::Data { width, values } => {
            for value in values {
                let lower = value.to_ascii_lowercase();
                if value.starts_with(['\'', '"']) {
                    if *width != DataWidth::Byte
                        || value.len() < 2
                        || !value.ends_with(value.chars().next().unwrap())
                    {
                        return Err("quoted data must be a terminated db string".into());
                    }
                } else if let Some(float) = lower
                    .strip_prefix("(float)")
                    .or_else(|| lower.strip_prefix("(double)"))
                {
                    float
                        .trim()
                        .parse::<f64>()
                        .map_err(|_| format!("invalid float data: {value}"))?;
                } else {
                    address(value)?;
                }
            }
            Ok(())
        }
        Stmt::LabelDef(_) => {
            // The engine parser returns a label before checking any trailing
            // statement. Validate that tail as well so errors cannot hide there.
            let tail = line
                .text
                .split_once(':')
                .map(|(_, t)| t.trim())
                .unwrap_or("");
            let ctx =
                source::error_ctx("CI", "syntax", &line.file, autoasm::error::Section::Enable);
            let nested = source::SrcLine {
                text: tail.into(),
                file: line.file.clone(),
                line: line.line,
            };
            for item in parser::parse_section(&[nested], &ctx).map_err(|e| e.to_string())? {
                statement(&item, bitness, depth + 1)?;
            }
            Ok(())
        }
        _ => Ok(()),
    }
}

fn check_asm(job: &Value) -> Result<(), String> {
    check_asm_at(job, 64).or_else(|error64| {
        check_asm_at(job, 32).map_err(|error32| format!("x64: {error64}; x86: {error32}"))
    })
}

fn check_asm_at(job: &Value, bitness: u32) -> Result<(), String> {
    use autoasm::{error::Section, parser, source};
    let package = Path::new(job["package"].as_str().ok_or("missing package")?);
    let file = job["file"].as_str().ok_or("missing ASM file")?;
    let src = source::load(package, file).map_err(|e| e.to_string())?;
    // Helpers may be section fragments; declared entry scripts need both sections.
    if job["entry"].as_bool().unwrap_or(false) {
        if src.enable.is_empty() || src.disable.is_empty() {
            return Err(
                "entry script must provide ENABLE and DISABLE sections after expanding includes"
                    .into(),
            );
        }
    }
    for (section, lines) in [
        (Section::Enable, src.enable),
        (Section::Disable, src.disable),
    ] {
        let ctx = source::error_ctx("CI", "syntax", file, section);
        let stmts = parser::parse_section(&lines, &ctx).map_err(|e| e.to_string())?;
        for line in stmts {
            statement(&line, bitness, 0)
                .map_err(|e| format!("{}:{} [{}]: {e}", line.file, line.line, section.label()))?;
        }
    }
    Ok(())
}

fn main() -> Result<(), Box<dyn std::error::Error>> {
    let mut input = String::new();
    io::stdin().read_to_string(&mut input)?;
    let jobs: Vec<Value> = serde_json::from_str(&input)?;
    let lua = mlua::Lua::new();
    let mut errors = Vec::new();
    for job in jobs {
        let name = job["name"].as_str().unwrap_or("source");
        let result = match job["kind"].as_str() {
            Some("lua") => lua
                .load(job["source"].as_str().ok_or("missing Lua source")?)
                .set_name(name)
                .into_function()
                .map(|_| ())
                .map_err(|e| e.to_string()),
            Some("asm") => check_asm(&job),
            _ => Err("unknown syntax check kind".into()),
        };
        if let Err(error) = result {
            errors.push(format!("{name}: {error}"));
        }
    }
    println!("{}", serde_json::to_string(&errors)?);
    Ok(())
}
