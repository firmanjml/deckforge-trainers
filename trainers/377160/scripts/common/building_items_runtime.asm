[ENABLE]
aobscanmodule(fo4_building_items_runtime_site,Fallout4.exe,8B 57 08 48 8B 0F E8 ?? ?? ?? ?? 48 83 C7 10 49 3B)
assert(fo4_building_items_runtime_site,8B 57 08 48 8B 0F)
alloc(fo4_building_items_runtime_mem,0x1000,fo4_building_items_runtime_site)
label(fo4_building_items_runtime_return)
label(fo4_building_items_runtime_code)

fo4_building_items_runtime_mem:

fo4_building_items_runtime_code:
  xor edx,edx
  mov [rdi+0x8],edx
  mov rcx,[rdi]
  jmp fo4_building_items_runtime_return

fo4_building_items_runtime_site:
  jmp fo4_building_items_runtime_mem
  nop 0x1
fo4_building_items_runtime_return:
registersymbol(fo4_building_items_runtime_site)

[DISABLE]
fo4_building_items_runtime_site:
  db 8B 57 08 48 8B 0F
unregistersymbol(fo4_building_items_runtime_site)
dealloc(fo4_building_items_runtime_mem)
