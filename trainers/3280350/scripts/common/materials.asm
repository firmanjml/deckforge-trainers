[ENABLE]
aobscanmodule(ds2_materials_scan,DS2.exe,A9 FE FD FF FF 74 ?? 48 8B 01 48 89 02 48 8B 41 08 48 89 42 08)
aobscanregion(ds2_materials_site,ds2_materials_scan+0x7,ds2_materials_scan+0xC,48 8B 01 48 89 02)
assert(ds2_materials_site,48 8B 01 48 89 02)
alloc(ds2_materials_mem,0x1000,ds2_materials_site)
label(ds2_carried_chiral_crystals_skip)
label(ds2_carried_resins_skip)
label(ds2_carried_metals_skip)
label(ds2_carried_ceramics_skip)
label(ds2_carried_chemicals_skip)
label(ds2_carried_special_alloys_skip)
label(ds2_materials_return)
label(ds2_materials_saved)
label(ds2_chiral_crystals)
label(ds2_resins)
label(ds2_metals)
label(ds2_ceramics)
label(ds2_chemicals)
label(ds2_special_alloys)
aobscanmodule(ds2_structure_stock_site,DS2.exe,8B 79 48 89 3A ?? 8B ?? 4C ?? 03 ?? 04)
assert(ds2_structure_stock_site,8B 79 48 89 3A)
alloc(ds2_structure_stock_mem,0x1000,ds2_structure_stock_site)
label(ds2_structure_stock_loop)
label(ds2_structure_stock_distance)
label(ds2_structure_stock_apply)
label(ds2_stored_chiral_crystals_skip)
label(ds2_stored_resins_skip)
label(ds2_stored_metals_skip)
label(ds2_stored_ceramics_skip)
label(ds2_stored_chemicals_skip)
label(ds2_stored_special_alloys_skip)
label(ds2_structure_stock_code)
label(ds2_structure_stock_return)
label(ds2_structure_stock_saved)

ds2_materials_mem:
  push rbx
  mov ebx,[ds2_chiral_crystals]
  test ebx,ebx
  jle ds2_carried_chiral_crystals_skip
  mov [rcx+0x0],rbx

ds2_carried_chiral_crystals_skip:
  mov ebx,[ds2_resins]
  test ebx,ebx
  jle ds2_carried_resins_skip
  mov [rcx+0x8],rbx

ds2_carried_resins_skip:
  mov ebx,[ds2_metals]
  test ebx,ebx
  jle ds2_carried_metals_skip
  mov [rcx+0x10],rbx

ds2_carried_metals_skip:
  mov ebx,[ds2_ceramics]
  test ebx,ebx
  jle ds2_carried_ceramics_skip
  mov [rcx+0x18],rbx

ds2_carried_ceramics_skip:
  mov ebx,[ds2_chemicals]
  test ebx,ebx
  jle ds2_carried_chemicals_skip
  mov [rcx+0x20],rbx

ds2_carried_chemicals_skip:
  mov ebx,[ds2_special_alloys]
  test ebx,ebx
  jle ds2_carried_special_alloys_skip
  mov [rcx+0x28],rbx

ds2_carried_special_alloys_skip:
  pop rbx
  readmem(ds2_materials_site,6)
  jmp ds2_materials_return

ds2_materials_saved:
  readmem(ds2_materials_site,6)

align 0x10
ds2_chiral_crystals:
  dd 0

ds2_resins:
  dd 0

ds2_metals:
  dd 0

ds2_ceramics:
  dd 0

ds2_chemicals:
  dd 0

ds2_special_alloys:
  dd 0


ds2_structure_stock_mem:
  push rax
  push rbx
  push rdx
  lea rbx,[rsp+0x18]
  lea rdx,[rsp+0x80]
  mov rdi,ds2_materials_site

// Only act when the call came from the material storage code.
ds2_structure_stock_loop:
  mov rax,[rbx]
  sub rax,rdi
  jns ds2_structure_stock_distance
  neg rax

ds2_structure_stock_distance:
  cmp rax,0x800
  jb ds2_structure_stock_apply
  add rbx,8
  cmp rbx,rdx
  jb ds2_structure_stock_loop
  jmp ds2_structure_stock_code

ds2_structure_stock_apply:
  mov eax,[ds2_chiral_crystals]
  test eax,eax
  jle ds2_stored_chiral_crystals_skip
  mov [rcx+0x48],eax

ds2_stored_chiral_crystals_skip:
  mov eax,[ds2_resins]
  test eax,eax
  jle ds2_stored_resins_skip
  mov [rcx+0x4C],eax

ds2_stored_resins_skip:
  mov eax,[ds2_metals]
  test eax,eax
  jle ds2_stored_metals_skip
  mov [rcx+0x50],eax

ds2_stored_metals_skip:
  mov eax,[ds2_ceramics]
  test eax,eax
  jle ds2_stored_ceramics_skip
  mov [rcx+0x54],eax

ds2_stored_ceramics_skip:
  mov eax,[ds2_chemicals]
  test eax,eax
  jle ds2_stored_chemicals_skip
  mov [rcx+0x58],eax

ds2_stored_chemicals_skip:
  mov eax,[ds2_special_alloys]
  test eax,eax
  jle ds2_stored_special_alloys_skip
  mov [rcx+0x5C],eax

ds2_stored_special_alloys_skip:

ds2_structure_stock_code:
  pop rdx
  pop rbx
  pop rax
  readmem(ds2_structure_stock_site,5)
  jmp ds2_structure_stock_return

ds2_structure_stock_saved:
  readmem(ds2_structure_stock_site,5)

ds2_materials_site:
  jmp ds2_materials_mem
  nop 0x1
ds2_materials_return:

ds2_structure_stock_site:
  jmp ds2_structure_stock_mem
ds2_structure_stock_return:

registersymbol(ds2_materials_site)
registersymbol(ds2_materials_saved)
registersymbol(ds2_chiral_crystals)
registersymbol(ds2_resins)
registersymbol(ds2_metals)
registersymbol(ds2_ceramics)
registersymbol(ds2_chemicals)
registersymbol(ds2_special_alloys)
registersymbol(ds2_structure_stock_site)
registersymbol(ds2_structure_stock_saved)

[DISABLE]
ds2_materials_site:
  readmem(ds2_materials_saved,6)

ds2_structure_stock_site:
  readmem(ds2_structure_stock_saved,5)

unregistersymbol(ds2_special_alloys)
unregistersymbol(ds2_chemicals)
unregistersymbol(ds2_ceramics)
unregistersymbol(ds2_metals)
unregistersymbol(ds2_resins)
unregistersymbol(ds2_chiral_crystals)
unregistersymbol(ds2_materials_saved)
unregistersymbol(ds2_materials_site)
unregistersymbol(ds2_structure_stock_saved)
unregistersymbol(ds2_structure_stock_site)
dealloc(ds2_materials_mem)
dealloc(ds2_structure_stock_mem)
