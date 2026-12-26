[ENABLE]
aobscanmodule(dl2_freeze_challenge_timer_site,gamedll_ph_x64_rwdi.dll,0F 2F 86 ?? ?? 00 00 73 ?? ?? 05 ?? ?? ?? E8 ?? ?? ?? ?? E9)
assert(dl2_freeze_challenge_timer_site,0F 2F 86 ?? ?? 00 00)
alloc(dl2_freeze_challenge_timer_mem,4096,dl2_freeze_challenge_timer_site)
label(dl2_freeze_challenge_timer_done)
label(dl2_freeze_challenge_timer_saved)
label(dl2_freeze_challenge_timer_return)

dl2_freeze_challenge_timer_mem:
push rax
  mov eax,[dl2_freeze_challenge_timer_saved+3]
  lea rax,[rsi+rax]
  cmp dword ptr [rax],0x3F800000
  jle dl2_freeze_challenge_timer_done
  mov dword ptr [rax],0x3DCCCCCD
dl2_freeze_challenge_timer_done:
  pop rax
  readmem(dl2_freeze_challenge_timer_site,7)
  jmp dl2_freeze_challenge_timer_return

align 8

dl2_freeze_challenge_timer_saved:
  readmem(dl2_freeze_challenge_timer_site,7)

dl2_freeze_challenge_timer_site:
  jmp dl2_freeze_challenge_timer_mem
  nop 2
dl2_freeze_challenge_timer_return:

registersymbol(dl2_freeze_challenge_timer_site)
registersymbol(dl2_freeze_challenge_timer_saved)

[DISABLE]
dl2_freeze_challenge_timer_site:
  readmem(dl2_freeze_challenge_timer_saved,7)
unregistersymbol(dl2_freeze_challenge_timer_saved)
unregistersymbol(dl2_freeze_challenge_timer_site)
dealloc(dl2_freeze_challenge_timer_mem)
