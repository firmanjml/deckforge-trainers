[ENABLE]
aobscanmodule(dl1_super_accuracy_site,gamedll_x64_rwdi.dll,F3 41 0F 11 87 94 00 00 00 E8)
assert(dl1_super_accuracy_site,F3 41 0F 11 87 94 00 00 00)
alloc(dl1_super_accuracy_mem,0x1000,dl1_super_accuracy_site)
label(dl1_super_accuracy_return)

dl1_super_accuracy_mem:
  xorps xmm0,xmm0
  movss [r15+0x94],xmm0
  movss [r15+0x98],xmm0
  jmp dl1_super_accuracy_return

dl1_super_accuracy_site:
  jmp dl1_super_accuracy_mem
  nop 0x4
dl1_super_accuracy_return:

registersymbol(dl1_super_accuracy_site)

[DISABLE]
dl1_super_accuracy_site:
  db F3 41 0F 11 87 94 00 00 00

unregistersymbol(dl1_super_accuracy_site)
dealloc(dl1_super_accuracy_mem)
