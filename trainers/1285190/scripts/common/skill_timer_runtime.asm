[ENABLE]
aobscanmodule(bl4_skill_timer_hook_scan,Borderlands4.exe,F3 0F 10 ?? ?? ?? ?? ?? F3 0F 5C ?? ?? ?? ?? E8 ?? ?? ?? ?? F3 0F 10 40 60)
aobscanregion(bl4_skill_timer_hook_site,bl4_skill_timer_hook_scan+0x14,bl4_skill_timer_hook_scan+0x18,F3 0F 10 40 60)
assert(bl4_skill_timer_hook_site,F3 0F 10 40 60)
alloc(bl4_skill_timer_hook_mem,0x1000,bl4_skill_timer_hook_site)
label(bl4_skill_timer_hook_return)
label(bl4_skill_timer_hook_is_cooldown)
label(bl4_skill_timer_hook_code)
label(bl4_skill_cooldown)
label(bl4_skill_duration)
label(bl4_skill_timer_hook_counter)

bl4_skill_timer_hook_mem:
  cmp dword ptr [rax+0x60],0x3C23D70A
  jg bl4_skill_timer_hook_is_cooldown
  cmp dword ptr [rax+0x54],0x3C23D70A
  jle bl4_skill_timer_hook_code
  cmp dword ptr [bl4_skill_duration],0x1
  jne bl4_skill_timer_hook_code
  movss xmm6,[rax+0x30]
  movss [rax+0xC8],xmm6
  jmp bl4_skill_timer_hook_code

bl4_skill_timer_hook_is_cooldown:
  cmp dword ptr [bl4_skill_cooldown],0x1
  jne bl4_skill_timer_hook_code
  dec dword ptr [bl4_skill_timer_hook_counter]
  jns bl4_skill_timer_hook_code
  mov dword ptr [bl4_skill_timer_hook_counter],#20
  mov dword ptr [rax+0xC8],0x461C3C00

bl4_skill_timer_hook_code:
  movss xmm0,[rax+0x60]
  jmp bl4_skill_timer_hook_return

align 0x10
bl4_skill_cooldown:
  dd 0

bl4_skill_duration:
  dd 0

align 0x10
bl4_skill_timer_hook_counter:
  dd #20

bl4_skill_timer_hook_site:
  jmp bl4_skill_timer_hook_mem
bl4_skill_timer_hook_return:
registersymbol(bl4_skill_timer_hook_site)
registersymbol(bl4_skill_cooldown)
registersymbol(bl4_skill_duration)

[DISABLE]
bl4_skill_timer_hook_site:
  db F3 0F 10 40 60
unregistersymbol(bl4_skill_duration)
unregistersymbol(bl4_skill_cooldown)
unregistersymbol(bl4_skill_timer_hook_site)
dealloc(bl4_skill_timer_hook_mem)
