[ENABLE]
aobscanmodule(dl2_ignore_crafting_requirements_site,gamedll_ph_x64_rwdi.dll,89 C3 85 C0 B8 00 00 00 00 ?? ?? ?? 0F 48)
assert(dl2_ignore_crafting_requirements_site,89 C3 85 C0 B8 00 00 00 00)
alloc(dl2_ignore_crafting_requirements_mem,4096,dl2_ignore_crafting_requirements_site)
label(dl2_ignore_crafting_requirements_saved)
label(dl2_ignore_crafting_requirements_return)

dl2_ignore_crafting_requirements_mem:
mov eax,#9999
  readmem(dl2_ignore_crafting_requirements_site,9)
  jmp dl2_ignore_crafting_requirements_return

align 8

dl2_ignore_crafting_requirements_saved:
  readmem(dl2_ignore_crafting_requirements_site,9)

dl2_ignore_crafting_requirements_site:
  jmp dl2_ignore_crafting_requirements_mem
  nop 4
dl2_ignore_crafting_requirements_return:

registersymbol(dl2_ignore_crafting_requirements_site)
registersymbol(dl2_ignore_crafting_requirements_saved)

[DISABLE]
dl2_ignore_crafting_requirements_site:
  readmem(dl2_ignore_crafting_requirements_saved,9)
unregistersymbol(dl2_ignore_crafting_requirements_saved)
unregistersymbol(dl2_ignore_crafting_requirements_site)
dealloc(dl2_ignore_crafting_requirements_mem)
