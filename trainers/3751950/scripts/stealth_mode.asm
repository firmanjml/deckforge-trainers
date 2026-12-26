[ENABLE]
aobscanmodule(acbf_stealth_mode_scan,ACBlackFlag.exe,BD 02 00 00 00 ?? ?? ?? ?? ?? ?? 0F 85 ?? ?? 00 00 ?? 8B ?? 24 ?? ?? ?? ?? E8 ?? ?? ?? ?? 89 E8 48 83 C4 ??)
aobscanregion(acbf_stealth_mode_site,acbf_stealth_mode_scan+0x1E,acbf_stealth_mode_scan+0x23,89 E8 48 83 C4 ??)
assert(acbf_stealth_mode_site,89 E8 48 83 C4 ??)
alloc(acbf_stealth_mode_mem,0x1000,acbf_stealth_mode_site)
label(acbf_stealth_mode_return)
label(acbf_stealth_mode_saved)

acbf_stealth_mode_mem:
  mov ebp,2
  readmem(acbf_stealth_mode_site,6)
  jmp acbf_stealth_mode_return

acbf_stealth_mode_saved:
  readmem(acbf_stealth_mode_site,6)

acbf_stealth_mode_site:
  jmp acbf_stealth_mode_mem
  nop 0x1
acbf_stealth_mode_return:

registersymbol(acbf_stealth_mode_site)
registersymbol(acbf_stealth_mode_saved)

[DISABLE]
acbf_stealth_mode_site:
  readmem(acbf_stealth_mode_saved,6)

unregistersymbol(acbf_stealth_mode_saved)
unregistersymbol(acbf_stealth_mode_site)
dealloc(acbf_stealth_mode_mem)
