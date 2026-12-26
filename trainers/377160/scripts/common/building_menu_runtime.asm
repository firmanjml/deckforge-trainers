[ENABLE]
aobscanmodule(fo4_building_menu_hook_site,Fallout4.exe,44 8B 43 08 48 8B 13 48 8D 4C 24 ?? E8 ?? ?? ?? ?? 85 C0 74 09 48 83 C3 10 48 3B DE 75 ?? 40 38 BC 24)
assert(fo4_building_menu_hook_site,44 8B 43 08 48 8B 13)
alloc(fo4_building_menu_hook_mem,0x1000,fo4_building_menu_hook_site)
label(fo4_building_menu_hook_return)
label(fo4_building_menu_hook_code)

fo4_building_menu_hook_mem:

fo4_building_menu_hook_code:
  mov r8d,0x1
  mov [rbx+0x8],r8d
  mov rdx,[rbx]
  jmp fo4_building_menu_hook_return

fo4_building_menu_hook_site:
  jmp fo4_building_menu_hook_mem
  nop 0x2
fo4_building_menu_hook_return:
registersymbol(fo4_building_menu_hook_site)

[DISABLE]
fo4_building_menu_hook_site:
  db 44 8B 43 08 48 8B 13
unregistersymbol(fo4_building_menu_hook_site)
dealloc(fo4_building_menu_hook_mem)
