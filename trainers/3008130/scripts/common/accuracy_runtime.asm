[ENABLE]
aobscanmodule(dlb_accuracy_runtime_site,gamedll_ph_x64_rwdi.dll,41 0F 2F 86 ?? ?? 00 00 76 ?? ?? ?? ?? E8 ?? ?? ?? ?? F3 ?? 0F 11 ?? ?? ?? 00 00 ?? 0F 2F ?? ?? ?? 00 00 73 ?? ?? ?? ?? ?? ?? ?? FF)
assert(dlb_accuracy_runtime_site,41 0F 2F 86 ?? ?? 00 00)
alloc(dlb_accuracy_runtime_mem,4096,dlb_accuracy_runtime_site)
label(dlb_accuracy_runtime_return)
label(dlb_accuracy_runtime_saved)
label(dlb_accuracy_value)

dlb_accuracy_runtime_mem:
push rax
  mov eax,[dlb_accuracy_runtime_saved+4]
  lea rax,[r14+rax]
  movss xmm0,[dlb_accuracy_value]
  movss [rax],xmm0
  movss [rax+4],xmm0
  comiss xmm0,[rax]
  pop rax
  jmp dlb_accuracy_runtime_return

dlb_accuracy_runtime_saved:
  readmem(dlb_accuracy_runtime_site,8)

align 4
dlb_accuracy_value:
  dd (float)0.25

dlb_accuracy_runtime_site:
  jmp dlb_accuracy_runtime_mem
  nop 3
dlb_accuracy_runtime_return:
registersymbol(dlb_accuracy_runtime_site)
registersymbol(dlb_accuracy_runtime_saved)

[DISABLE]
dlb_accuracy_runtime_site:
  readmem(dlb_accuracy_runtime_saved,8)
unregistersymbol(dlb_accuracy_runtime_saved)
unregistersymbol(dlb_accuracy_runtime_site)
dealloc(dlb_accuracy_runtime_mem)
