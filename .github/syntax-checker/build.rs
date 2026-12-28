use std::{env, fs, path::PathBuf};

fn main() {
    println!("cargo:rerun-if-env-changed=DECKFORGE_SOURCE_DIR");
    let root = PathBuf::from(
        env::var("DECKFORGE_SOURCE_DIR")
            .expect("set DECKFORGE_SOURCE_DIR to the pinned DeckForge checkout"),
    )
    .canonicalize()
    .expect("DeckForge source directory must exist")
    .join("forge/src");
    let module = |name: &str, file: &str| {
        let path = root.join(file);
        assert!(path.is_file(), "missing engine source: {}", path.display());
        println!("cargo:rerun-if-changed={}", path.display());
        format!("#[path = {:?}] pub mod {name};\n", path.to_str().unwrap())
    };
    let mut source = module("error", "error.rs");
    source += &format!(
        "mod trainer {{ {} }}",
        module("package", "trainer/package.rs")
    );
    source += "mod autoasm {";
    for name in ["error", "expr", "source", "parser", "assemble"] {
        source += &module(name, &format!("autoasm/{name}.rs"));
    }
    source += "}";
    fs::write(
        PathBuf::from(env::var("OUT_DIR").unwrap()).join("engine_modules.rs"),
        source,
    )
    .unwrap();
}
