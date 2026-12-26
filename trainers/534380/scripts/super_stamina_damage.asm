[ENABLE]
aobscanmodule(dl2_super_stamina_damage_site,gamedll_ph_x64_rwdi.dll,F3 0F 11 01 48 8B 48 18 0F 2F 09 72 ?? 0F 2F ?? 10 73)
assert(dl2_super_stamina_damage_site,F3 0F 11 01 48 8B 48 18)
alloc(dl2_super_stamina_damage_mem,4096,dl2_super_stamina_damage_site)
label(dl2_super_stamina_damage_saved)
label(dl2_super_stamina_damage_return)

dl2_super_stamina_damage_mem:
xorps xmm0,xmm0
  readmem(dl2_super_stamina_damage_site,8)
  jmp dl2_super_stamina_damage_return

align 8

dl2_super_stamina_damage_saved:
  readmem(dl2_super_stamina_damage_site,8)

dl2_super_stamina_damage_site:
  jmp dl2_super_stamina_damage_mem
  nop 3
dl2_super_stamina_damage_return:

registersymbol(dl2_super_stamina_damage_site)
registersymbol(dl2_super_stamina_damage_saved)

[DISABLE]
dl2_super_stamina_damage_site:
  readmem(dl2_super_stamina_damage_saved,8)
unregistersymbol(dl2_super_stamina_damage_saved)
unregistersymbol(dl2_super_stamina_damage_site)
dealloc(dl2_super_stamina_damage_mem)
