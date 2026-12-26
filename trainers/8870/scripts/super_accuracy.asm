[ENABLE]
aobscanmodule(bsi_super_accuracy_site,BioShockInfinite.exe,F3 0F 58 86 DC 09 00 00 F3 0F 11 86 ?? ?? 00 00 F3 0F 10)
assert(bsi_super_accuracy_site,F3 0F 58 86 DC 09 00 00)
alloc(bsi_super_accuracy_mem,0x1000,bsi_super_accuracy_site)
label(bsi_super_accuracy_return)

bsi_super_accuracy_mem:
  xorps xmm0,xmm0
  jmp bsi_super_accuracy_return

bsi_super_accuracy_site:
  jmp bsi_super_accuracy_mem
  nop 0x3
bsi_super_accuracy_return:

registersymbol(bsi_super_accuracy_site)

[DISABLE]
bsi_super_accuracy_site:
  db F3 0F 58 86 DC 09 00 00

unregistersymbol(bsi_super_accuracy_site)
dealloc(bsi_super_accuracy_mem)
