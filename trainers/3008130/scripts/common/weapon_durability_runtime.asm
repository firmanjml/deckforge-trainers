[ENABLE]
aobscanmodule(dlb_weapon_durability_runtime_site,gamedll_ph_x64_rwdi.dll,48 8B 07 48 8B CF FF 90 ?? ?? 00 00 0F 2F ?? 73 ?? 0F 57 F6)
assert(dlb_weapon_durability_runtime_site,48 8B 07 48 8B CF)
alloc(dlb_weapon_durability_runtime_mem,4096,dlb_weapon_durability_runtime_site)
label(dlb_weapon_durability_runtime_return)
label(dlb_weapon_durability_runtime_saved)

dlb_weapon_durability_runtime_mem:
mov eax,#9999
  cvtsi2ss xmm6,eax
  mov rax,[rdi]
  mov rcx,rdi
  jmp dlb_weapon_durability_runtime_return

dlb_weapon_durability_runtime_saved:
  readmem(dlb_weapon_durability_runtime_site,6)



dlb_weapon_durability_runtime_site:
  jmp dlb_weapon_durability_runtime_mem
  nop 1
dlb_weapon_durability_runtime_return:
registersymbol(dlb_weapon_durability_runtime_site)
registersymbol(dlb_weapon_durability_runtime_saved)

[DISABLE]
dlb_weapon_durability_runtime_site:
  readmem(dlb_weapon_durability_runtime_saved,6)
unregistersymbol(dlb_weapon_durability_runtime_saved)
unregistersymbol(dlb_weapon_durability_runtime_site)
dealloc(dlb_weapon_durability_runtime_mem)
