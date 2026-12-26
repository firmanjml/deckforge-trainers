[ENABLE]
aobscanmodule(dl2_super_accuracy_site,gamedll_ph_x64_rwdi.dll,41 0F 2F 86 ?? ?? 00 00 76 ?? ?? ?? ?? E8 ?? ?? ?? ?? F3 ?? 0F 11 ?? ?? ?? 00 00 ?? 0F 2F ?? ?? ?? 00 00 73 ?? ?? ?? ?? ?? ?? ?? FF)
assert(dl2_super_accuracy_site,41 0F 2F 86 ?? ?? 00 00)
alloc(dl2_super_accuracy_mem,4096,dl2_super_accuracy_site)
label(dl2_super_accuracy_accuracy)
label(dl2_super_accuracy_saved)
label(dl2_super_accuracy_return)

dl2_super_accuracy_mem:
push rax
  mov eax,[dl2_super_accuracy_saved+4]
  lea rax,[r14+rax]
  movss xmm0,[dl2_super_accuracy_accuracy]
  movss [rax],xmm0
  movss [rax+4],xmm0
  pop rax
  readmem(dl2_super_accuracy_site,8)
  jmp dl2_super_accuracy_return

align 8
dl2_super_accuracy_accuracy:
  dd (float)0.25
dl2_super_accuracy_saved:
  readmem(dl2_super_accuracy_site,8)

dl2_super_accuracy_site:
  jmp dl2_super_accuracy_mem
  nop 3
dl2_super_accuracy_return:

registersymbol(dl2_super_accuracy_site)
registersymbol(dl2_super_accuracy_saved)

[DISABLE]
dl2_super_accuracy_site:
  readmem(dl2_super_accuracy_saved,8)
unregistersymbol(dl2_super_accuracy_saved)
unregistersymbol(dl2_super_accuracy_site)
dealloc(dl2_super_accuracy_mem)
