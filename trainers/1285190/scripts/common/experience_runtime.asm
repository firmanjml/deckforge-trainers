[ENABLE]
aobscanmodule(bl4_experience_hook_site,Borderlands4.exe,48 89 FA 49 89 F0 E8 ?? ?? ?? ?? ?? 8B ?? ?? ?? 00 00 ?? 85 ?? 74 ?? ?? 81 ?? ?? ?? 00 00 ?? ?? ?? ?? ?? ?? E8)
assert(bl4_experience_hook_site,48 89 FA 49 89 F0)
alloc(bl4_experience_hook_mem,0x1000,bl4_experience_hook_site)
label(bl4_experience_hook_return)
label(bl4_experience_hook_code)
label(bl4_exp)
label(bl4_expmul)

bl4_experience_hook_mem:
  cmp dword ptr [bl4_expmul],0x0
  jle @f
  push rsi
  fild dword ptr [rsp]
  fmul dword ptr [bl4_expmul]
  fistp dword ptr [rsp]
  pop rsi
@@:
  cmp dword ptr [bl4_exp],0x1
  jne bl4_experience_hook_code
  mov esi,#9999999

bl4_experience_hook_code:
  mov rdx,rdi
  mov r8,rsi
  jmp bl4_experience_hook_return

align 0x10
bl4_exp:
  dd 0

bl4_expmul:
  dd 0

bl4_experience_hook_site:
  jmp bl4_experience_hook_mem
  nop 0x1
bl4_experience_hook_return:
registersymbol(bl4_experience_hook_site)
registersymbol(bl4_exp)
registersymbol(bl4_expmul)

[DISABLE]
bl4_experience_hook_site:
  db 48 89 FA 49 89 F0
unregistersymbol(bl4_expmul)
unregistersymbol(bl4_exp)
unregistersymbol(bl4_experience_hook_site)
dealloc(bl4_experience_hook_mem)
