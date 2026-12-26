[ENABLE]
aobscanmodule(fo4_minimum_building_requirement_site,Fallout4.exe,44 8B 43 08 48 8D 8D ?? ?? 00 00 48 8B 13 E8 ?? ?? ?? ?? 85 C0 74 ?? ?? ?? ?? ?? ?? ?? ?? 75 ?? ?? 8B)
assert(fo4_minimum_building_requirement_site,44 8B 43 08 48 8D 8D ?? ?? 00 00)
alloc(fo4_minimum_building_requirement_mem,0x1000,fo4_minimum_building_requirement_site)
label(fo4_minimum_building_requirement_return)
label(fo4_minimum_building_requirement_saved)
label(fo4_minimum_building_requirement_code)

fo4_minimum_building_requirement_mem:

fo4_minimum_building_requirement_code:
  mov r8d,0x1
  mov [rbx+0x8],r8d
  db 48 8D 8D // lea rcx,[rbp+s1]
  readmem(fo4_minimum_building_requirement_site+0x7,4)
  jmp fo4_minimum_building_requirement_return

fo4_minimum_building_requirement_saved:
  readmem(fo4_minimum_building_requirement_site,11)

fo4_minimum_building_requirement_site:
  jmp fo4_minimum_building_requirement_mem
  nop 0x6
fo4_minimum_building_requirement_return:
registersymbol(fo4_minimum_building_requirement_site)
registersymbol(fo4_minimum_building_requirement_saved)

[DISABLE]
fo4_minimum_building_requirement_site:
  readmem(fo4_minimum_building_requirement_saved,11)
unregistersymbol(fo4_minimum_building_requirement_saved)
unregistersymbol(fo4_minimum_building_requirement_site)
dealloc(fo4_minimum_building_requirement_mem)
