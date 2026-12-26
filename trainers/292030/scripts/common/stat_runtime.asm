[ENABLE]
aobscanmodule(w3_stat_hook_site,witcher3.exe,C5 FA 11 34 88 83 ?? 06 75)
assert(w3_stat_hook_site,C5 FA 11 34 88)
alloc(w3_stat_hook_mem,0x1000,w3_stat_hook_site)
label(w3_stat_hook_return)
label(w3_stat_hook_notplayer)
label(w3_stat_hook_code)
label(w3_stat_hook_skip_code)
label(w3_ohk)

w3_stat_hook_mem:
  cmp ecx,0x0
  jne w3_stat_hook_skip_code
  push rbx
  mov rbx,w3_player
  cmp [rbx],rax
  jne w3_stat_hook_notplayer
  mov rbx,w3_health
  cmp dword ptr [rbx],0x1
  jne @f
  movss xmm6,[rax+0x4]
@@:
  jmp w3_stat_hook_code

w3_stat_hook_notplayer:
  cmp dword ptr [w3_ohk],0x1
  jne w3_stat_hook_code
  comiss xmm6,[rax]
  jae w3_stat_hook_code
  comiss xmm6,[rax+0x4]
  jae w3_stat_hook_code
  xorps xmm6,xmm6

w3_stat_hook_code:
  pop rbx

w3_stat_hook_skip_code:
  movss [rax+rcx*4],xmm6
  jmp w3_stat_hook_return

align 0x10
w3_ohk:
  dd 0

w3_stat_hook_site:
  jmp w3_stat_hook_mem
w3_stat_hook_return:
registersymbol(w3_stat_hook_site)
registersymbol(w3_ohk)

[DISABLE]
w3_stat_hook_site:
  db C5 FA 11 34 88
unregistersymbol(w3_ohk)
unregistersymbol(w3_stat_hook_site)
dealloc(w3_stat_hook_mem)
