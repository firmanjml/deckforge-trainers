[ENABLE]
aobscanmodule(di2_experience_hook_site,DeadIsland-Win64-Shipping.exe,83 B9 ?? 01 00 00 00 8B FA ?? 8B ?? 7E ?? ?? 8B ?? ?? ?? 00 00 ?? 63)
assert(di2_experience_hook_site,83 B9 ?? 01 00 00 00)
alloc(di2_experience_hook_mem,0x1000,di2_experience_hook_site)
label(di2_experience_hook_return)
label(di2_experience_hook_saved)
label(di2_experience_hook_code)
label(di2_exp)
label(di2_expmul)

di2_experience_hook_mem:
  cmp dword ptr [di2_expmul],0x0
  jle @f
  cmp edx,0x0
  jle @f
  push rdx
  fild dword ptr [rsp]
  fmul dword ptr [di2_expmul]
  fistp dword ptr [rsp]
  pop rdx
@@:
  cmp dword ptr [di2_exp],0x1
  jne di2_experience_hook_code
  mov edx,#99999999

di2_experience_hook_code:
  db 83 B9 // cmp dword ptr [rcx+s1],00
  readmem(di2_experience_hook_site+0x2,4)
  db 00
  jmp di2_experience_hook_return

align 0x10
di2_exp:
  dd 0

di2_expmul:
  dd 0

di2_experience_hook_saved:
  readmem(di2_experience_hook_site,7)

di2_experience_hook_site:
  jmp di2_experience_hook_mem
  nop 0x2
di2_experience_hook_return:
registersymbol(di2_experience_hook_site)
registersymbol(di2_experience_hook_saved)
registersymbol(di2_exp)
registersymbol(di2_expmul)

[DISABLE]
di2_experience_hook_site:
  readmem(di2_experience_hook_saved,7)
unregistersymbol(di2_expmul)
unregistersymbol(di2_exp)
unregistersymbol(di2_experience_hook_saved)
unregistersymbol(di2_experience_hook_site)
dealloc(di2_experience_hook_mem)
