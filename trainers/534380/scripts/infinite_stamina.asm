[ENABLE]
aobscanmodule(dl2_infinite_stamina_site,gamedll_ph_x64_rwdi.dll,F3 0F 10 80 ?? ?? 00 00 0F 2F 43 10 72 ?? 48 8B ?? 08 48 ?? ?? FF 90 ?? ?? 00 00)
assert(dl2_infinite_stamina_site,F3 0F 10 80 ?? ?? 00 00)
alloc(dl2_infinite_stamina_mem,4096,dl2_infinite_stamina_site)
label(dl2_infinite_stamina_saved)
label(dl2_infinite_stamina_return)

dl2_infinite_stamina_mem:
mov dword ptr [rbx+0x10],0x461c3c00
  readmem(dl2_infinite_stamina_site,8)
  jmp dl2_infinite_stamina_return

align 8

dl2_infinite_stamina_saved:
  readmem(dl2_infinite_stamina_site,8)

dl2_infinite_stamina_site:
  jmp dl2_infinite_stamina_mem
  nop 3
dl2_infinite_stamina_return:

registersymbol(dl2_infinite_stamina_site)
registersymbol(dl2_infinite_stamina_saved)

[DISABLE]
dl2_infinite_stamina_site:
  readmem(dl2_infinite_stamina_saved,8)
unregistersymbol(dl2_infinite_stamina_saved)
unregistersymbol(dl2_infinite_stamina_site)
dealloc(dl2_infinite_stamina_mem)
