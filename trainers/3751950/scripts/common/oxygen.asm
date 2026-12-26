[ENABLE]
aobscanmodule(acbf_oxygen_site,ACBlackFlag.exe,C5 FA 10 49 ?? C4 ?? ?? ?? ?? ?? ?? ?? ?? C5 F0 57 ?? C4 ?? ?? ?? ?? ?? 00 00)
assert(acbf_oxygen_site,C5 FA 10 49 ??)
alloc(acbf_oxygen_mem,0x1000,acbf_oxygen_site)
label(acbf_oxygen_infinite)
label(acbf_oxygen_code)
label(acbf_oxygen_return)
label(acbf_oxygen_saved)
label(acbf_infinite_oxygen)
label(acbf_oxygen_drain_rate)

acbf_oxygen_mem:
  readmem(acbf_oxygen_site,5)
  cmp dword ptr [acbf_oxygen_drain_rate],0
  jle acbf_oxygen_infinite
  mulss xmm1,dword ptr [acbf_oxygen_drain_rate]

acbf_oxygen_infinite:
  cmp dword ptr [acbf_infinite_oxygen],1
  jne acbf_oxygen_code
  xorps xmm1,xmm1

acbf_oxygen_code:
  jmp acbf_oxygen_return

acbf_oxygen_saved:
  readmem(acbf_oxygen_site,5)

align 0x10
acbf_infinite_oxygen:
  dd 0

acbf_oxygen_drain_rate:
  dd 0

acbf_oxygen_site:
  jmp acbf_oxygen_mem
acbf_oxygen_return:

registersymbol(acbf_oxygen_site)
registersymbol(acbf_oxygen_saved)
registersymbol(acbf_infinite_oxygen)
registersymbol(acbf_oxygen_drain_rate)

[DISABLE]
acbf_oxygen_site:
  readmem(acbf_oxygen_saved,5)

unregistersymbol(acbf_oxygen_drain_rate)
unregistersymbol(acbf_infinite_oxygen)
unregistersymbol(acbf_oxygen_saved)
unregistersymbol(acbf_oxygen_site)
dealloc(acbf_oxygen_mem)
