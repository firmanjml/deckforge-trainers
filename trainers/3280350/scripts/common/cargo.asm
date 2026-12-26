[ENABLE]
aobscanmodule(ds2_cargo_site,DS2.exe,C4 C1 7A 10 91 ?? ?? 00 00 C5 ?? 57 ?? C5 ?? 58 ?? 8B ?? ?? ?? ?? ?? 2A)
assert(ds2_cargo_site,C4 C1 7A 10 91 ?? ?? 00 00)
alloc(ds2_cargo_mem,0x1000,ds2_cargo_site)
label(ds2_contents_skip)
label(ds2_cargo_code)
label(ds2_cargo_return)
label(ds2_cargo_saved)
label(ds2_max_contents_durability)
label(ds2_max_container_durability)
aobscanmodule(ds2_cargo_wear_site,DS2.exe,C5 FA 11 8F ?? ?? 00 00 C5 ?? 5C ?? ?? 85 ?? 74)
assert(ds2_cargo_wear_site,C5 FA 11 8F ?? ?? 00 00)
alloc(ds2_cargo_wear_mem,0x1000,ds2_cargo_wear_site)
label(ds2_cargo_wear_code)
label(ds2_cargo_wear_end)
label(ds2_cargo_wear_return)
label(ds2_cargo_wear_saved)

ds2_cargo_mem:
  push rdx
  db 49 8D 91 // lea rdx,[r9+durability offset]
  readmem(ds2_cargo_site+0x5,4)
  cmp dword ptr [ds2_max_contents_durability],1
  jne ds2_contents_skip
  mov dword ptr [rdx],0x497423F0 // 999999.0

ds2_contents_skip:
  cmp dword ptr [ds2_max_container_durability],1
  jne ds2_cargo_code
  cmp dword ptr [rdx-4],0
  jle ds2_cargo_code
  mov dword ptr [rdx-4],0x497423F0

ds2_cargo_code:
  pop rdx
  readmem(ds2_cargo_site,9)
  jmp ds2_cargo_return

ds2_cargo_saved:
  readmem(ds2_cargo_site,9)

align 0x10
ds2_max_contents_durability:
  dd 0

ds2_max_container_durability:
  dd 0


ds2_cargo_wear_mem:
  cmp dword ptr [ds2_max_contents_durability],1
  jne ds2_cargo_wear_code
  db 0F 2F 8F // comiss xmm1,dword ptr [rdi+durability offset]
  readmem(ds2_cargo_wear_site+0x4,4)
  jbe ds2_cargo_wear_end

ds2_cargo_wear_code:
  readmem(ds2_cargo_wear_site,8)

ds2_cargo_wear_end:
  jmp ds2_cargo_wear_return

ds2_cargo_wear_saved:
  readmem(ds2_cargo_wear_site,8)

ds2_cargo_site:
  jmp ds2_cargo_mem
  nop 0x4
ds2_cargo_return:

ds2_cargo_wear_site:
  jmp ds2_cargo_wear_mem
  nop 0x3
ds2_cargo_wear_return:

registersymbol(ds2_cargo_site)
registersymbol(ds2_cargo_saved)
registersymbol(ds2_max_contents_durability)
registersymbol(ds2_max_container_durability)
registersymbol(ds2_cargo_wear_site)
registersymbol(ds2_cargo_wear_saved)

[DISABLE]
ds2_cargo_site:
  readmem(ds2_cargo_saved,9)

ds2_cargo_wear_site:
  readmem(ds2_cargo_wear_saved,8)

unregistersymbol(ds2_max_container_durability)
unregistersymbol(ds2_max_contents_durability)
unregistersymbol(ds2_cargo_saved)
unregistersymbol(ds2_cargo_site)
unregistersymbol(ds2_cargo_wear_saved)
unregistersymbol(ds2_cargo_wear_site)
dealloc(ds2_cargo_mem)
dealloc(ds2_cargo_wear_mem)
