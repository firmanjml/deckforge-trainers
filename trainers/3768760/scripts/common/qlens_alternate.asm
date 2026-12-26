[ENABLE]
aobscanmodule(fl_qlens_alternate_site,007FirstLight.exe,F3 0F 10 49 08 ?? 38 ?? 28 74)
assert(fl_qlens_alternate_site,F3 0F 10 49 08)
alloc(fl_qlens_alternate_mem,0x1000,fl_qlens_alternate_site)
label(fl_qlens_alternate_chemical_check)
label(fl_qlens_alternate_refill)
label(fl_qlens_alternate_code)
label(fl_qlens_alternate_return)
label(fl_qlens_alternate_saved)
label(fl_qlens_alternate_battery)
label(fl_qlens_alternate_chemical)

fl_qlens_alternate_mem:
  push rax
  push rdx
  mov rdx,[rcx]
  mov rax,0xE9D48F66D0739118 // battery
  cmp rax,rdx
  jne fl_qlens_alternate_chemical_check
  cmp dword ptr [fl_qlens_alternate_battery],1
  je fl_qlens_alternate_refill
  jmp fl_qlens_alternate_code

fl_qlens_alternate_chemical_check:
  mov rax,0xDDA4E6476A130FCA // chemical
  cmp rax,rdx
  jne fl_qlens_alternate_code
  cmp dword ptr [fl_qlens_alternate_chemical],1
  jne fl_qlens_alternate_code

fl_qlens_alternate_refill:
  mov edx,[rcx+0x18]
  mov [rcx+8],edx

fl_qlens_alternate_code:
  pop rdx
  pop rax
  readmem(fl_qlens_alternate_site,5)
  jmp fl_qlens_alternate_return

fl_qlens_alternate_saved:
  readmem(fl_qlens_alternate_site,5)

align 0x10
fl_qlens_alternate_battery:
  dd 0

fl_qlens_alternate_chemical:
  dd 0

fl_qlens_alternate_site:
  jmp fl_qlens_alternate_mem
fl_qlens_alternate_return:

registersymbol(fl_qlens_alternate_site)
registersymbol(fl_qlens_alternate_saved)
registersymbol(fl_qlens_alternate_battery)
registersymbol(fl_qlens_alternate_chemical)

[DISABLE]
fl_qlens_alternate_site:
  readmem(fl_qlens_alternate_saved,5)

unregistersymbol(fl_qlens_alternate_chemical)
unregistersymbol(fl_qlens_alternate_battery)
unregistersymbol(fl_qlens_alternate_saved)
unregistersymbol(fl_qlens_alternate_site)
dealloc(fl_qlens_alternate_mem)
