[ENABLE]
aobscanmodule(fl_qlens_site,007FirstLight.exe,C5 FA 10 51 08 ?? 38 ?? 28 74 ?? C5)
assert(fl_qlens_site,C5 FA 10 51 08)
alloc(fl_qlens_mem,0x1000,fl_qlens_site)
label(fl_qlens_chemical_check)
label(fl_qlens_refill)
label(fl_qlens_code)
label(fl_qlens_return)
label(fl_qlens_saved)
label(fl_qlens_battery)
label(fl_qlens_chemical)

fl_qlens_mem:
  push rax
  push rdx
  mov rdx,[rcx]
  mov rax,0xE9D48F66D0739118 // battery
  cmp rax,rdx
  jne fl_qlens_chemical_check
  cmp dword ptr [fl_qlens_battery],1
  je fl_qlens_refill
  jmp fl_qlens_code

fl_qlens_chemical_check:
  mov rax,0xDDA4E6476A130FCA // chemical
  cmp rax,rdx
  jne fl_qlens_code
  cmp dword ptr [fl_qlens_chemical],1
  jne fl_qlens_code

fl_qlens_refill:
  mov edx,[rcx+0x18]
  mov [rcx+8],edx

fl_qlens_code:
  pop rdx
  pop rax
  readmem(fl_qlens_site,5)
  jmp fl_qlens_return

fl_qlens_saved:
  readmem(fl_qlens_site,5)

align 0x10
fl_qlens_battery:
  dd 0

fl_qlens_chemical:
  dd 0

fl_qlens_site:
  jmp fl_qlens_mem
fl_qlens_return:

registersymbol(fl_qlens_site)
registersymbol(fl_qlens_saved)
registersymbol(fl_qlens_battery)
registersymbol(fl_qlens_chemical)

[DISABLE]
fl_qlens_site:
  readmem(fl_qlens_saved,5)

unregistersymbol(fl_qlens_chemical)
unregistersymbol(fl_qlens_battery)
unregistersymbol(fl_qlens_saved)
unregistersymbol(fl_qlens_site)
dealloc(fl_qlens_mem)
