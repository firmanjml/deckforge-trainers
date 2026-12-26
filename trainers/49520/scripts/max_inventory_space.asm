[ENABLE]
aobscanmodule(bl2_max_inventory_space_site,Borderlands2.exe,8B 81 B8 01 00 00 C3 CC CC CC CC CC CC CC CC CC)
assert(bl2_max_inventory_space_site,8B 81 B8 01 00 00)
alloc(bl2_max_inventory_space_mem,0x1000,bl2_max_inventory_space_site)
label(bl2_max_inventory_space_return)

bl2_max_inventory_space_mem:
  mov dword ptr [ecx+0x1b8],0x64
  mov eax,dword ptr [ecx+0x1b8]
  jmp bl2_max_inventory_space_return

bl2_max_inventory_space_site:
  jmp bl2_max_inventory_space_mem
  nop 0x1
bl2_max_inventory_space_return:

registersymbol(bl2_max_inventory_space_site)

[DISABLE]
bl2_max_inventory_space_site:
  db 8B 81 B8 01 00 00

unregistersymbol(bl2_max_inventory_space_site)
dealloc(bl2_max_inventory_space_mem)
