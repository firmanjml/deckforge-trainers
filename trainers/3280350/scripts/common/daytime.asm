[ENABLE]
aobscanmodule(ds2_daytime_scan,DS2.exe,C5 F2 5E ?? ?? ?? ?? ?? C5 FA 58 59 20 C5)
aobscanregion(ds2_daytime_site,ds2_daytime_scan+0x8,ds2_daytime_scan+0xC,C5 FA 58 59 20)
assert(ds2_daytime_site,C5 FA 58 59 20)
alloc(ds2_daytime_mem,0x1000,ds2_daytime_site)
label(ds2_time_speed_skip)
label(ds2_daytime_code)
label(ds2_daytime_return)
label(ds2_daytime_saved)
label(ds2_longest_step)
label(ds2_freeze_daytime)
label(ds2_time_speed)

ds2_daytime_mem:
  comiss xmm0,dword ptr [ds2_longest_step]
  ja ds2_daytime_code
  cmp dword ptr [ds2_time_speed],0
  jle ds2_time_speed_skip
  mulss xmm0,dword ptr [ds2_time_speed]

ds2_time_speed_skip:
  cmp dword ptr [ds2_freeze_daytime],1
  jne ds2_daytime_code
  xorps xmm0,xmm0

ds2_daytime_code:
  readmem(ds2_daytime_site,5)
  jmp ds2_daytime_return

ds2_daytime_saved:
  readmem(ds2_daytime_site,5)

align 0x10
ds2_longest_step:
  dd 0x41200000

ds2_freeze_daytime:
  dd 0

ds2_time_speed:
  dd 0

ds2_daytime_site:
  jmp ds2_daytime_mem
ds2_daytime_return:

registersymbol(ds2_daytime_site)
registersymbol(ds2_daytime_saved)
registersymbol(ds2_freeze_daytime)
registersymbol(ds2_time_speed)

[DISABLE]
ds2_daytime_site:
  readmem(ds2_daytime_saved,5)

unregistersymbol(ds2_time_speed)
unregistersymbol(ds2_freeze_daytime)
unregistersymbol(ds2_daytime_saved)
unregistersymbol(ds2_daytime_site)
dealloc(ds2_daytime_mem)
