[ENABLE]
aobscanmodule(dl2_experience_runtime_site,gamedll_ph_x64_rwdi.dll,4C 8B 71 18 48 8B C2 48 F7 D0 ?? ?? ?? ?? ?? ?? ?? ?? ?? 3B ?? 77 ?? ?? 8D ?? ?? EB)
assert(dl2_experience_runtime_site,4C 8B 71 18 48 8B C2)
alloc(dl2_experience_runtime_mem,4096,dl2_experience_runtime_site)
label(dl2_experience_runtime_infinite)
label(dl2_experience_runtime_done)
label(dl2_experience_runtime_on)
label(dl2_experience_runtime_multiplier)
label(dl2_experience_runtime_saved)
label(dl2_experience_runtime_return)

dl2_experience_runtime_mem:
pushfq
  mov r14,[rcx+0x18]
  test r14,r14
  jle dl2_experience_runtime_done
  test rdx,rdx
  jle dl2_experience_runtime_done
  cmp dword ptr [dl2_experience_runtime_multiplier],0
  je dl2_experience_runtime_infinite
  push rdx
  fild qword ptr [rsp]
  fmul dword ptr [dl2_experience_runtime_multiplier]
  fistp qword ptr [rsp]
  pop rdx
dl2_experience_runtime_infinite:
  cmp dword ptr [dl2_experience_runtime_on],1
  jne dl2_experience_runtime_done
  mov eax,#999999999
  cmp r14,rax
  jae dl2_experience_runtime_done
  mov rdx,rax
dl2_experience_runtime_done:
  mov rax,rdx
  popfq
  jmp dl2_experience_runtime_return

align 8
dl2_experience_runtime_on:
  dd 0
dl2_experience_runtime_multiplier:
  dd 0
dl2_experience_runtime_saved:
  readmem(dl2_experience_runtime_site,7)

dl2_experience_runtime_site:
  jmp dl2_experience_runtime_mem
  nop 2
dl2_experience_runtime_return:

registersymbol(dl2_experience_runtime_site)
registersymbol(dl2_experience_runtime_saved)
registersymbol(dl2_experience_runtime_on)
registersymbol(dl2_experience_runtime_multiplier)

[DISABLE]
dl2_experience_runtime_site:
  readmem(dl2_experience_runtime_saved,7)
unregistersymbol(dl2_experience_runtime_multiplier)
unregistersymbol(dl2_experience_runtime_on)
unregistersymbol(dl2_experience_runtime_saved)
unregistersymbol(dl2_experience_runtime_site)
dealloc(dl2_experience_runtime_mem)
