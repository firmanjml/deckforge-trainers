[ENABLE]
aobscanmodule(dl1_infinite_stamina_site,gamedll_x64_rwdi.dll,F3 0F 10 4B 10 0F 57 F6 0F 2F CE 73)
assert(dl1_infinite_stamina_site,F3 0F 10 4B 10)
alloc(dl1_infinite_stamina_mem,0x1000,dl1_infinite_stamina_site)
label(dl1_infinite_stamina_return)

dl1_infinite_stamina_mem:
  mov dword ptr [rbx+0x10],0x40A00000 // 5.0
  movss xmm1,[rbx+0x10]
  jmp dl1_infinite_stamina_return

dl1_infinite_stamina_site:
  jmp dl1_infinite_stamina_mem
dl1_infinite_stamina_return:

registersymbol(dl1_infinite_stamina_site)

[DISABLE]
dl1_infinite_stamina_site:
  db F3 0F 10 4B 10

unregistersymbol(dl1_infinite_stamina_site)
dealloc(dl1_infinite_stamina_mem)
