[ENABLE]
aobscanmodule(bl2_no_recoil_site,Borderlands2.exe,F3 0F 10 8F 10 0E 00 00 F3 0F 10 87 0C 0E 00 00)
assert(bl2_no_recoil_site,F3 0F 10 8F 10 0E 00 00)
alloc(bl2_no_recoil_mem,0x1000,bl2_no_recoil_site)
label(bl2_no_recoil_return)

bl2_no_recoil_mem:
  mov dword ptr [edi+0xe0c],0
  mov dword ptr [edi+0xe10],0
  mov dword ptr [edi+0xe14],0
  mov dword ptr [edi+0xe18],0
  mov dword ptr [edi+0xe1c],0
  movss xmm1,dword ptr [edi+0xe10]
  jmp bl2_no_recoil_return

bl2_no_recoil_site:
  jmp bl2_no_recoil_mem
  nop 0x3
bl2_no_recoil_return:

registersymbol(bl2_no_recoil_site)

[DISABLE]
bl2_no_recoil_site:
  db F3 0F 10 8F 10 0E 00 00

unregistersymbol(bl2_no_recoil_site)
dealloc(bl2_no_recoil_mem)
