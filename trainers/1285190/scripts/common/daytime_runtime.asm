[ENABLE]
aobscanmodule(bl4_daytime_hook_site,Borderlands4.exe,F3 0F 58 8B ?? ?? 00 00 F3 0F 11 ?? ?? ?? 00 00 ?? ?? ?? ?? ?? ?? E8 ?? ?? ?? ?? F3 0F 10 ?? ?? ?? 00 00)
assert(bl4_daytime_hook_site,F3 0F 58 8B ?? ?? 00 00)
alloc(bl4_daytime_hook_mem,0x1000,bl4_daytime_hook_site)
label(bl4_daytime_hook_return)
label(bl4_daytime_hook_saved)
label(bl4_daytime_hook_code)
label(bl4_daytime)
label(bl4_timespeed)
label(bl4_daytime_hook_value_check)

bl4_daytime_hook_mem:
  comiss xmm1,[bl4_daytime_hook_value_check]
  ja bl4_daytime_hook_code
  cmp dword ptr [bl4_timespeed],0x0
  jle @f
  mulss xmm1,[bl4_timespeed]
@@:
  cmp dword ptr [bl4_daytime],0x1
  jne bl4_daytime_hook_code
  xorps xmm1,xmm1

bl4_daytime_hook_code:
  db F3 0F 58 8B // addss xmm1,[rbx+s1]
  readmem(bl4_daytime_hook_site+0x4,4)
  jmp bl4_daytime_hook_return

align 0x10
bl4_daytime:
  dd 0

bl4_timespeed:
  dd 0

align 0x10
bl4_daytime_hook_value_check:
  dd (float)0.01

bl4_daytime_hook_saved:
  readmem(bl4_daytime_hook_site,8)

bl4_daytime_hook_site:
  jmp bl4_daytime_hook_mem
  nop 0x3
bl4_daytime_hook_return:
registersymbol(bl4_daytime_hook_site)
registersymbol(bl4_daytime_hook_saved)
registersymbol(bl4_daytime)
registersymbol(bl4_timespeed)

[DISABLE]
bl4_daytime_hook_site:
  readmem(bl4_daytime_hook_saved,8)
unregistersymbol(bl4_timespeed)
unregistersymbol(bl4_daytime)
unregistersymbol(bl4_daytime_hook_saved)
unregistersymbol(bl4_daytime_hook_site)
dealloc(bl4_daytime_hook_mem)
