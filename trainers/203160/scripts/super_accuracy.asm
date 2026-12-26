[ENABLE]
aobscanmodule(tr_super_accuracy_site,TombRaider.exe,0F 57 C0 0F 2F D0 0F 86 ?? ?? 00 00 F3 0F 10 ?? ?? ?? 00 00)
assert(tr_super_accuracy_site,0F 57 C0 0F 2F D0)
alloc(tr_super_accuracy_mem,0x1000,tr_super_accuracy_site)
label(tr_super_accuracy_return)
label(tr_super_accuracy_saved)

tr_super_accuracy_mem:
  xorps xmm2,xmm2
  readmem(tr_super_accuracy_site,6)
  jmp tr_super_accuracy_return

tr_super_accuracy_saved:
  readmem(tr_super_accuracy_site,6)

tr_super_accuracy_site:
  jmp tr_super_accuracy_mem
  nop 0x1
tr_super_accuracy_return:

registersymbol(tr_super_accuracy_site)
registersymbol(tr_super_accuracy_saved)

[DISABLE]
tr_super_accuracy_site:
  readmem(tr_super_accuracy_saved,6)

unregistersymbol(tr_super_accuracy_saved)
unregistersymbol(tr_super_accuracy_site)
dealloc(tr_super_accuracy_mem)
