[ENABLE]
aobscanmodule(dl2_infinite_weapon_durability_site,gamedll_ph_x64_rwdi.dll,48 8B 07 48 89 F9 FF 90 ?? ?? 00 00 0F 2F ?? 73 ?? 0F 57 F6)
assert(dl2_infinite_weapon_durability_site,48 8B 07 48 89 F9)
alloc(dl2_infinite_weapon_durability_mem,4096,dl2_infinite_weapon_durability_site)
label(dl2_infinite_weapon_durability_saved)
label(dl2_infinite_weapon_durability_return)

dl2_infinite_weapon_durability_mem:
mov eax,#9999
  cvtsi2ss xmm6,eax
  readmem(dl2_infinite_weapon_durability_site,6)
  jmp dl2_infinite_weapon_durability_return

align 8

dl2_infinite_weapon_durability_saved:
  readmem(dl2_infinite_weapon_durability_site,6)

dl2_infinite_weapon_durability_site:
  jmp dl2_infinite_weapon_durability_mem
  nop 1
dl2_infinite_weapon_durability_return:

registersymbol(dl2_infinite_weapon_durability_site)
registersymbol(dl2_infinite_weapon_durability_saved)

[DISABLE]
dl2_infinite_weapon_durability_site:
  readmem(dl2_infinite_weapon_durability_saved,6)
unregistersymbol(dl2_infinite_weapon_durability_saved)
unregistersymbol(dl2_infinite_weapon_durability_site)
dealloc(dl2_infinite_weapon_durability_mem)
