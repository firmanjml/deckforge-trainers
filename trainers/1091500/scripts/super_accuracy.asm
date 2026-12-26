[ENABLE]
aobscanmodule(cp_super_accuracy_site,Cyberpunk2077.exe,F3 0F 11 89 ?? ?? 00 00 ?? 8B ?? ?? ?? 00 00 0F 57 ?? F3 0F)
assert(cp_super_accuracy_site,F3 0F 11 89 ?? ?? 00 00)
alloc(cp_super_accuracy_mem,0x1000,cp_super_accuracy_site)
label(cp_super_accuracy_return)
label(cp_super_accuracy_saved)
label(cp_super_accuracy_code)

cp_super_accuracy_mem:

cp_super_accuracy_code:
  xorps xmm1,xmm1
  db F3 0F 11 89 // movss [rcx+s1],xmm1
  readmem(cp_super_accuracy_site+0x4,4)
  jmp cp_super_accuracy_return

cp_super_accuracy_saved:
  readmem(cp_super_accuracy_site,8)

cp_super_accuracy_site:
  jmp cp_super_accuracy_mem
  nop 0x3
cp_super_accuracy_return:
registersymbol(cp_super_accuracy_site)
registersymbol(cp_super_accuracy_saved)

[DISABLE]
cp_super_accuracy_site:
  readmem(cp_super_accuracy_saved,8)
unregistersymbol(cp_super_accuracy_saved)
unregistersymbol(cp_super_accuracy_site)
dealloc(cp_super_accuracy_mem)
