[ENABLE]
aobscanmodule(dl2_sprint_runtime_scan,gamedll_ph_x64_rwdi.dll,FF 90 ?? ?? 00 00 F3 0F 10 90 ?? ?? 00 00 0F 2F ?? 77 ?? F3 0F 10 ?? ?? ?? ?? ?? F2)
aobscanregion(dl2_sprint_runtime_site,dl2_sprint_runtime_scan+0x6,dl2_sprint_runtime_scan+0xD,F3 0F 10 90 ?? ?? 00 00)
assert(dl2_sprint_runtime_site,F3 0F 10 90 ?? ?? 00 00)
alloc(dl2_sprint_runtime_mem,4096,dl2_sprint_runtime_site)
label(dl2_sprint_runtime_multiply)
label(dl2_sprint_runtime_done)
label(dl2_sprint_runtime_multiplier)
label(dl2_sprint_runtime_default)
label(dl2_sprint_runtime_saved)
label(dl2_sprint_runtime_return)

dl2_sprint_runtime_mem:
pushfq
  push rdx
  mov edx,[dl2_sprint_runtime_saved+4]
  lea rdx,[rax+rdx]
  cmp dword ptr [dl2_sprint_runtime_multiplier],0
  js dl2_sprint_runtime_done
  jne dl2_sprint_runtime_multiply
  movss xmm2,[dl2_sprint_runtime_default]
  movss [rdx],xmm2
  mov dword ptr [dl2_sprint_runtime_multiplier],-1
  jmp dl2_sprint_runtime_done
dl2_sprint_runtime_multiply:
  movss xmm2,[dl2_sprint_runtime_default]
  mulss xmm2,[dl2_sprint_runtime_multiplier]
  movss [rdx],xmm2
dl2_sprint_runtime_done:
  pop rdx
  popfq
  readmem(dl2_sprint_runtime_site,8)
  jmp dl2_sprint_runtime_return

align 8
dl2_sprint_runtime_multiplier:
  dd 0xFFFFFFFF // -1: leave the game value alone
dl2_sprint_runtime_default:
  dd (float)6.0
dl2_sprint_runtime_saved:
  readmem(dl2_sprint_runtime_site,8)

dl2_sprint_runtime_site:
  jmp dl2_sprint_runtime_mem
  nop 3
dl2_sprint_runtime_return:

registersymbol(dl2_sprint_runtime_site)
registersymbol(dl2_sprint_runtime_saved)
registersymbol(dl2_sprint_runtime_multiplier)

[DISABLE]
dl2_sprint_runtime_site:
  readmem(dl2_sprint_runtime_saved,8)
unregistersymbol(dl2_sprint_runtime_multiplier)
unregistersymbol(dl2_sprint_runtime_saved)
unregistersymbol(dl2_sprint_runtime_site)
dealloc(dl2_sprint_runtime_mem)
