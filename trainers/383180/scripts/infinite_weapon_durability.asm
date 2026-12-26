[ENABLE]
aobscanmodule(dir_infinite_weapon_durability_site,gamedll_x64_rwdi.dll,F3 0F 10 47 54 48 ?? ?? ?? ?? 0F 2E 83)
assert(dir_infinite_weapon_durability_site,F3 0F 10 47 54)
alloc(dir_infinite_weapon_durability_mem,0x1000,dir_infinite_weapon_durability_site)
label(dir_infinite_weapon_durability_return)

dir_infinite_weapon_durability_mem:
  mov dword ptr [rdi+0x54],0x461c3c00
  movss xmm0,dword ptr [rdi+0x54]
  jmp dir_infinite_weapon_durability_return

dir_infinite_weapon_durability_site:
  jmp dir_infinite_weapon_durability_mem
dir_infinite_weapon_durability_return:

registersymbol(dir_infinite_weapon_durability_site)

[DISABLE]
dir_infinite_weapon_durability_site:
  db F3 0F 10 47 54

unregistersymbol(dir_infinite_weapon_durability_site)
dealloc(dir_infinite_weapon_durability_mem)
