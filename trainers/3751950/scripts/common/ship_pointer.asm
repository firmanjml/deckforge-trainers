[ENABLE]
aobscanmodule(acbf_ship_pointer_scan,ACBlackFlag.exe,41 B0 01 E8 ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? 0F 84 ?? ?? 00 00 F6 ?? ?? 80 0F 84 ?? ?? 00 00 4C 8B 38 4D 85 FF)
aobscanregion(acbf_ship_pointer_site,acbf_ship_pointer_scan+0x25,acbf_ship_pointer_scan+0x2A,4C 8B 38 4D 85 FF)
assert(acbf_ship_pointer_site,4C 8B 38 4D 85 FF)
alloc(acbf_ship_pointer_mem,0x1000,acbf_ship_pointer_site)
label(acbf_ship_pointer_return)
label(acbf_ship_pointer_saved)

acbf_ship_pointer_mem:
  mov [acbf_player_ship],rax
  readmem(acbf_ship_pointer_site,6)
  jmp acbf_ship_pointer_return

acbf_ship_pointer_saved:
  readmem(acbf_ship_pointer_site,6)

acbf_ship_pointer_site:
  jmp acbf_ship_pointer_mem
  nop 0x1
acbf_ship_pointer_return:

registersymbol(acbf_ship_pointer_site)
registersymbol(acbf_ship_pointer_saved)

[DISABLE]
acbf_ship_pointer_site:
  readmem(acbf_ship_pointer_saved,6)

unregistersymbol(acbf_ship_pointer_saved)
unregistersymbol(acbf_ship_pointer_site)
dealloc(acbf_ship_pointer_mem)
