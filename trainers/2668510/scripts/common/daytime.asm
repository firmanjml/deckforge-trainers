[ENABLE]
aobscanmodule(rdr_daytime_site,RDR.exe,F3 0F 58 C6 F3 0F 11 43 58 F3 0F 5C ?? F3 0F 5C ?? F3 0F 11)
assert(rdr_daytime_site,F3 0F 58 C6 F3 0F 11 43 58)
alloc(rdr_daytime_mem,0x1000,rdr_daytime_site)
label(rdr_freeze_daytime_skip)
label(rdr_daytime_code)
label(rdr_daytime_return)
label(rdr_daytime_saved)
label(rdr_one_hour)
label(rdr_freeze_daytime)
label(rdr_add_hour)

rdr_daytime_mem:
  cmp dword ptr [rdr_freeze_daytime],1
  jne rdr_freeze_daytime_skip
  xorps xmm6,xmm6

rdr_freeze_daytime_skip:
  cmp dword ptr [rdr_add_hour],1
  jne rdr_daytime_code
  mov dword ptr [rdr_add_hour],0
  movss xmm6,dword ptr [rdr_one_hour]

rdr_daytime_code:
  addss xmm0,xmm6
  movss dword ptr [rbx+0x58],xmm0
  jmp rdr_daytime_return

rdr_daytime_saved:
  readmem(rdr_daytime_site,9)

align 0x10
rdr_one_hour:
  dd 0x45610000

rdr_freeze_daytime:
  dd 0

rdr_add_hour:
  dd 0

rdr_daytime_site:
  jmp rdr_daytime_mem
  nop 0x4
rdr_daytime_return:

registersymbol(rdr_daytime_site)
registersymbol(rdr_daytime_saved)
registersymbol(rdr_freeze_daytime)
registersymbol(rdr_add_hour)

[DISABLE]
rdr_daytime_site:
  readmem(rdr_daytime_saved,9)

unregistersymbol(rdr_add_hour)
unregistersymbol(rdr_freeze_daytime)
unregistersymbol(rdr_daytime_saved)
unregistersymbol(rdr_daytime_site)
dealloc(rdr_daytime_mem)
