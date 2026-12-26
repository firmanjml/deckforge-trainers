[ENABLE]
aobscanmodule(acbf_daytime_site,ACBlackFlag.exe,C5 FA 58 00 C5 FA 11 00 C5 FA 11 05 ?? ?? ?? ?? C5 FA 10 ?? C5 FA 10)
assert(acbf_daytime_site,C5 FA 58 00 C5 FA 11 00)
alloc(acbf_daytime_mem,0x1000,acbf_daytime_site)
label(acbf_daytime_hour)
label(acbf_daytime_code)
label(acbf_daytime_return)
label(acbf_daytime_saved)
label(acbf_one_hour)
label(acbf_freeze_daytime)
label(acbf_add_hour)

acbf_daytime_mem:
  cmp dword ptr [acbf_freeze_daytime],1
  jne acbf_daytime_hour
  xorps xmm0,xmm0

acbf_daytime_hour:
  cmp dword ptr [acbf_add_hour],1
  jne acbf_daytime_code
  mov dword ptr [acbf_add_hour],0
  movss xmm0,dword ptr [acbf_one_hour]

acbf_daytime_code:
  readmem(acbf_daytime_site,8)
  jmp acbf_daytime_return

acbf_daytime_saved:
  readmem(acbf_daytime_site,8)

align 0x10
acbf_one_hour:
  dd 0x3F800000

acbf_freeze_daytime:
  dd 0

acbf_add_hour:
  dd 0

acbf_daytime_site:
  jmp acbf_daytime_mem
  nop 0x3
acbf_daytime_return:

registersymbol(acbf_daytime_site)
registersymbol(acbf_daytime_saved)
registersymbol(acbf_freeze_daytime)
registersymbol(acbf_add_hour)

[DISABLE]
acbf_daytime_site:
  readmem(acbf_daytime_saved,8)

unregistersymbol(acbf_add_hour)
unregistersymbol(acbf_freeze_daytime)
unregistersymbol(acbf_daytime_saved)
unregistersymbol(acbf_daytime_site)
dealloc(acbf_daytime_mem)
