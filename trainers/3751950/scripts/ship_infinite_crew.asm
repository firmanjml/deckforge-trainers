[ENABLE]
aobscanmodule(acbf_ship_infinite_crew_site,ACBlackFlag.exe,C5 FA 11 59 0C C5 FA 11 ?? ?? C6 ?? ?? 01 EB)
assert(acbf_ship_infinite_crew_site,C5 FA 11 59 0C)
alloc(acbf_ship_infinite_crew_mem,0x1000,acbf_ship_infinite_crew_site)
label(acbf_ship_infinite_crew_restore)
label(acbf_ship_infinite_crew_code)
label(acbf_ship_infinite_crew_return)
label(acbf_ship_infinite_crew_saved)

acbf_ship_infinite_crew_mem:
  cmp dword ptr [rcx+8],0x41A00000 // 20.0
  je acbf_ship_infinite_crew_restore
  cmp dword ptr [rcx+8],0x41F00000 // 30.0
  je acbf_ship_infinite_crew_restore
  cmp dword ptr [rcx+8],0x42200000 // 40.0
  jne acbf_ship_infinite_crew_code

acbf_ship_infinite_crew_restore:
  movss xmm3,dword ptr [rcx+8]

acbf_ship_infinite_crew_code:
  readmem(acbf_ship_infinite_crew_site,5)
  jmp acbf_ship_infinite_crew_return

acbf_ship_infinite_crew_saved:
  readmem(acbf_ship_infinite_crew_site,5)

acbf_ship_infinite_crew_site:
  jmp acbf_ship_infinite_crew_mem
acbf_ship_infinite_crew_return:

registersymbol(acbf_ship_infinite_crew_site)
registersymbol(acbf_ship_infinite_crew_saved)

[DISABLE]
acbf_ship_infinite_crew_site:
  readmem(acbf_ship_infinite_crew_saved,5)

unregistersymbol(acbf_ship_infinite_crew_saved)
unregistersymbol(acbf_ship_infinite_crew_site)
dealloc(acbf_ship_infinite_crew_mem)
