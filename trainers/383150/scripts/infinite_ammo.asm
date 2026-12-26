[ENABLE]
aobscanmodule(di_infinite_ammo_site,gamedll_x64_rwdi.dll,83 BC 83 7C 11 00 00 00 7E ?? 41)
assert(di_infinite_ammo_site,83 BC 83 7C 11 00 00 00)
alloc(di_infinite_ammo_mem,0x1000,di_infinite_ammo_site)
label(di_infinite_ammo_return)

di_infinite_ammo_mem:
  mov dword ptr [rbx+rax*4+0x117c],0x63
  cmp dword ptr [rbx+rax*4+0x117c],0
  jmp di_infinite_ammo_return

di_infinite_ammo_site:
  jmp di_infinite_ammo_mem
  nop 0x3
di_infinite_ammo_return:

registersymbol(di_infinite_ammo_site)

[DISABLE]
di_infinite_ammo_site:
  db 83 BC 83 7C 11 00 00 00

unregistersymbol(di_infinite_ammo_site)
dealloc(di_infinite_ammo_mem)
