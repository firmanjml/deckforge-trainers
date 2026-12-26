[ENABLE]
aobscanmodule(di2_no_crafting_requirements_site,DeadIsland-Win64-Shipping.exe,0F 10 07 48 8B 5C 24 ?? ?? 8B ?? 24 ?? ?? 89 ?? 40)
assert(di2_no_crafting_requirements_site,0F 10 07 48 8B 5C 24 ??)
alloc(di2_no_crafting_requirements_mem,0x1000,di2_no_crafting_requirements_site)
label(di2_no_crafting_requirements_return)
label(di2_no_crafting_requirements_saved)
label(di2_no_crafting_requirements_code)

di2_no_crafting_requirements_mem:
  mov dword ptr [rdi+0x8],0x0

di2_no_crafting_requirements_code:
  db 0F
  db 10
  db 07
  db 48
  db 8B
  db 5C
  db 24
  readmem(di2_no_crafting_requirements_site+0x7,1)
  jmp di2_no_crafting_requirements_return

di2_no_crafting_requirements_saved:
  readmem(di2_no_crafting_requirements_site,8)

di2_no_crafting_requirements_site:
  jmp di2_no_crafting_requirements_mem
  nop 0x3
di2_no_crafting_requirements_return:
registersymbol(di2_no_crafting_requirements_site)
registersymbol(di2_no_crafting_requirements_saved)

[DISABLE]
di2_no_crafting_requirements_site:
  readmem(di2_no_crafting_requirements_saved,8)
unregistersymbol(di2_no_crafting_requirements_saved)
unregistersymbol(di2_no_crafting_requirements_site)
dealloc(di2_no_crafting_requirements_mem)
