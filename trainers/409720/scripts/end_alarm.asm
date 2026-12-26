[ENABLE]
aobscanmodule(bs2_end_alarm_site,Bioshock2HD.exe,8B 47 40 D9 47 60 D8 A0 ?? ?? ?? ?? E8)
assert(bs2_end_alarm_site,8B 47 40 D9 47 60)
alloc(bs2_end_alarm_mem,0x1000,bs2_end_alarm_site)
label(bs2_end_alarm_return)

bs2_end_alarm_mem:
  mov eax,dword ptr [edi+0x40]
  fldz
  fst dword ptr [edi+0x60]
  jmp bs2_end_alarm_return

bs2_end_alarm_site:
  jmp bs2_end_alarm_mem
  nop 0x1
bs2_end_alarm_return:

registersymbol(bs2_end_alarm_site)

[DISABLE]
bs2_end_alarm_site:
  db 8B 47 40 D9 47 60

unregistersymbol(bs2_end_alarm_site)
dealloc(bs2_end_alarm_mem)
