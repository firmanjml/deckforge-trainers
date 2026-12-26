[ENABLE]
aobscanmodule(fo4_super_accuracy_site,Fallout4.exe,F3 0F 58 83 90 00 00 00 ?? 0F 28)
assert(fo4_super_accuracy_site,F3 0F 58 83 90 00 00 00)
alloc(fo4_super_accuracy_mem,0x1000,fo4_super_accuracy_site)
label(fo4_super_accuracy_return)
label(fo4_super_accuracy_code)

fo4_super_accuracy_mem:

fo4_super_accuracy_code:
  xorps xmm0,xmm0
  movss [rbx+0x90],xmm0
  jmp fo4_super_accuracy_return

fo4_super_accuracy_site:
  jmp fo4_super_accuracy_mem
  nop 0x3
fo4_super_accuracy_return:
registersymbol(fo4_super_accuracy_site)

[DISABLE]
fo4_super_accuracy_site:
  db F3 0F 58 83 90 00 00 00
unregistersymbol(fo4_super_accuracy_site)
dealloc(fo4_super_accuracy_mem)
