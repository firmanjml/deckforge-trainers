[ENABLE]
aobscanmodule(dl1_daytime_site,gamedll_x64_rwdi.dll,F3 0F 10 8E A4 00 00 00 0F 2F ?? 72)
assert(dl1_daytime_site,F3 0F 10 8E A4 00 00 00)
alloc(dl1_daytime_mem,0x1000,dl1_daytime_site)
label(dl1_daytime_return)
label(dl1_daytime_code)
label(dl1_change_daytime)
label(dl1_hours_per_day)

dl1_daytime_mem:
  cmp dword ptr [dl1_change_daytime],0x0
  je dl1_daytime_code
  fild dword ptr [dl1_change_daytime]
  fdiv dword ptr [dl1_hours_per_day]
  fadd dword ptr [rsi+0xA4]
  fstp dword ptr [rsi+0xA4]
  mov dword ptr [dl1_change_daytime],0x0
  cmp dword ptr [rsi+0xA4],0x0
  jge dl1_daytime_code
  mov dword ptr [rsi+0xA4],0x0

dl1_daytime_code:
  movss xmm1,[rsi+0xA4]
  jmp dl1_daytime_return

align 0x10
dl1_change_daytime:
  dd 0

dl1_hours_per_day:
  dd (float)24

dl1_daytime_site:
  jmp dl1_daytime_mem
  nop 0x3
dl1_daytime_return:

registersymbol(dl1_daytime_site)
registersymbol(dl1_change_daytime)

[DISABLE]
dl1_daytime_site:
  db F3 0F 10 8E A4 00 00 00

unregistersymbol(dl1_change_daytime)
unregistersymbol(dl1_daytime_site)
dealloc(dl1_daytime_mem)
