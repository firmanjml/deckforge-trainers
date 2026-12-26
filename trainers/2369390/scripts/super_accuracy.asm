[ENABLE]
aobscanmodule(fc6_super_accuracy_site,FC_m64d3d12.dll,F3 0F 10 B1 ?? ?? 00 00 74 ?? 48 8B ?? ?? ?? 00 00 EB)
assert(fc6_super_accuracy_site,F3 0F 10 B1 ?? ?? 00 00)
alloc(fc6_super_accuracy_mem,0x1000,fc6_super_accuracy_site)
label(fc6_super_accuracy_return)
label(fc6_super_accuracy_saved)

fc6_super_accuracy_mem:
  xorps xmm6,xmm6
  db F3 0F 11 B1 // movss dword ptr [rcx], xmm6 <s1>
  readmem(fc6_super_accuracy_site+0x4,2)
  db 00 00
  jmp fc6_super_accuracy_return

fc6_super_accuracy_saved:
  readmem(fc6_super_accuracy_site,8)

fc6_super_accuracy_site:
  jmp fc6_super_accuracy_mem
  nop 0x3
fc6_super_accuracy_return:

registersymbol(fc6_super_accuracy_site)
registersymbol(fc6_super_accuracy_saved)

[DISABLE]
fc6_super_accuracy_site:
  readmem(fc6_super_accuracy_saved,8)

unregistersymbol(fc6_super_accuracy_saved)
unregistersymbol(fc6_super_accuracy_site)
dealloc(fc6_super_accuracy_mem)
