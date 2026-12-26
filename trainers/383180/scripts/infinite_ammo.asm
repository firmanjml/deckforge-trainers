[ENABLE]
aobscanmodule(dir_infinite_ammo_site,gamedll_x64_rwdi.dll,83 BC 83 7C 11 00 00 00 7E ?? 41)
assert(dir_infinite_ammo_site,83 BC 83 7C 11 00 00 00)
alloc(dir_infinite_ammo_mem,0x1000,dir_infinite_ammo_site)
label(dir_infinite_ammo_return)

dir_infinite_ammo_mem:
  mov dword ptr [rbx+rax*4+0x117c],0x63
  cmp dword ptr [rbx+rax*4+0x117c],0
  jmp dir_infinite_ammo_return

dir_infinite_ammo_site:
  jmp dir_infinite_ammo_mem
  nop 0x3
dir_infinite_ammo_return:

registersymbol(dir_infinite_ammo_site)

[DISABLE]
dir_infinite_ammo_site:
  db 83 BC 83 7C 11 00 00 00

unregistersymbol(dir_infinite_ammo_site)
dealloc(dir_infinite_ammo_mem)
