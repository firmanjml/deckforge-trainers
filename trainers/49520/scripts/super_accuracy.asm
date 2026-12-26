[ENABLE]
aobscanmodule(bl2_super_accuracy_site,Borderlands2.exe,F3 0F 10 40 6C F3 0F 11 45 0C D9 45 0C 5D C2 08 00)
assert(bl2_super_accuracy_site,F3 0F 10 40 6C)
alloc(bl2_super_accuracy_mem,0x1000,bl2_super_accuracy_site)
label(bl2_super_accuracy_at_31)
label(bl2_super_accuracy_return)

bl2_super_accuracy_mem:
  cmp dword ptr [eax+0x4c],0
  je bl2_super_accuracy_at_31
  cmp dword ptr [eax+0xb0],0
  je bl2_super_accuracy_at_31
  cmp dword ptr [eax+0x6c],0x41c80000
  jge bl2_super_accuracy_at_31
  mov dword ptr [eax+0x6c],0

bl2_super_accuracy_at_31:
  movss xmm0,dword ptr [eax+0x6c]
  jmp bl2_super_accuracy_return

bl2_super_accuracy_site:
  jmp bl2_super_accuracy_mem
bl2_super_accuracy_return:

registersymbol(bl2_super_accuracy_site)

[DISABLE]
bl2_super_accuracy_site:
  db F3 0F 10 40 6C

unregistersymbol(bl2_super_accuracy_site)
dealloc(bl2_super_accuracy_mem)
