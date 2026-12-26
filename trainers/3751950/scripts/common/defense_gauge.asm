[ENABLE]
aobscanmodule(acbf_defense_gauge_site,ACBlackFlag.exe,C5 C2 5D CE 48 83 C1 08 ?? ?? ?? E8 ?? ?? ?? ?? C7 ?? 00 00 00 00)
assert(acbf_defense_gauge_site,C5 C2 5D CE 48 83 C1 08)
alloc(acbf_defense_gauge_mem,0x1000,acbf_defense_gauge_site)
label(acbf_defense_gauge_break)
label(acbf_defense_gauge_code)
label(acbf_defense_gauge_return)
label(acbf_defense_gauge_saved)
label(acbf_gauge_damage)
label(acbf_easy_break)
label(acbf_gauge_multiplier)

acbf_defense_gauge_mem:
  readmem(acbf_defense_gauge_site,8)
  cmp dword ptr [acbf_gauge_multiplier],0
  jle acbf_defense_gauge_break
  mulss xmm1,dword ptr [acbf_gauge_multiplier]

acbf_defense_gauge_break:
  cmp dword ptr [acbf_easy_break],1
  jne acbf_defense_gauge_code
  movss xmm1,dword ptr [acbf_gauge_damage]

acbf_defense_gauge_code:
  jmp acbf_defense_gauge_return

acbf_defense_gauge_saved:
  readmem(acbf_defense_gauge_site,8)

align 0x10
acbf_gauge_damage:
  dd 0x497423F0

acbf_easy_break:
  dd 0

acbf_gauge_multiplier:
  dd 0

acbf_defense_gauge_site:
  jmp acbf_defense_gauge_mem
  nop 0x3
acbf_defense_gauge_return:

registersymbol(acbf_defense_gauge_site)
registersymbol(acbf_defense_gauge_saved)
registersymbol(acbf_easy_break)
registersymbol(acbf_gauge_multiplier)

[DISABLE]
acbf_defense_gauge_site:
  readmem(acbf_defense_gauge_saved,8)

unregistersymbol(acbf_gauge_multiplier)
unregistersymbol(acbf_easy_break)
unregistersymbol(acbf_defense_gauge_saved)
unregistersymbol(acbf_defense_gauge_site)
dealloc(acbf_defense_gauge_mem)
