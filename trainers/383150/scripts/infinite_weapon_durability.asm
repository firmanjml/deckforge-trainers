[ENABLE]
aobscanmodule(di_infinite_weapon_durability_site,gamedll_x64_rwdi.dll,F3 0F 10 47 54 48 ?? ?? ?? ?? 0F 2E 83)
assert(di_infinite_weapon_durability_site,F3 0F 10 47 54)
alloc(di_infinite_weapon_durability_mem,0x1000,di_infinite_weapon_durability_site)
label(di_infinite_weapon_durability_return)

di_infinite_weapon_durability_mem:
  mov dword ptr [rdi+0x54],0x461c3c00
  movss xmm0,dword ptr [rdi+0x54]
  jmp di_infinite_weapon_durability_return

di_infinite_weapon_durability_site:
  jmp di_infinite_weapon_durability_mem
di_infinite_weapon_durability_return:

registersymbol(di_infinite_weapon_durability_site)

[DISABLE]
di_infinite_weapon_durability_site:
  db F3 0F 10 47 54

unregistersymbol(di_infinite_weapon_durability_site)
dealloc(di_infinite_weapon_durability_mem)
