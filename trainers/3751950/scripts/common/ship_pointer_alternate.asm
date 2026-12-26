[ENABLE]
aobscanmodule(acbf_ship_pointer_alternate_scan,ACBlackFlag.exe,84 C0 0F 84 ?? ?? 00 00 ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? E8 ?? ?? ?? ?? 48 8B 00 F6 40 0B 80 0F 84 ?? ?? 00 00)
aobscanregion(acbf_ship_pointer_alternate_site,acbf_ship_pointer_alternate_scan+0x19,acbf_ship_pointer_alternate_scan+0x1F,48 8B 00 F6 40 0B 80)
assert(acbf_ship_pointer_alternate_site,48 8B 00 F6 40 0B 80)
alloc(acbf_ship_pointer_alternate_mem,0x1000,acbf_ship_pointer_alternate_site)
label(acbf_ship_pointer_alternate_return)
label(acbf_ship_pointer_alternate_saved)

acbf_ship_pointer_alternate_mem:
  push rdx
  mov rdx,[rax]
  mov [acbf_player_ship],rdx
  pop rdx
  readmem(acbf_ship_pointer_alternate_site,7)
  jmp acbf_ship_pointer_alternate_return

acbf_ship_pointer_alternate_saved:
  readmem(acbf_ship_pointer_alternate_site,7)

acbf_ship_pointer_alternate_site:
  jmp acbf_ship_pointer_alternate_mem
  nop 0x2
acbf_ship_pointer_alternate_return:

registersymbol(acbf_ship_pointer_alternate_site)
registersymbol(acbf_ship_pointer_alternate_saved)

[DISABLE]
acbf_ship_pointer_alternate_site:
  readmem(acbf_ship_pointer_alternate_saved,7)

unregistersymbol(acbf_ship_pointer_alternate_saved)
unregistersymbol(acbf_ship_pointer_alternate_site)
dealloc(acbf_ship_pointer_alternate_mem)
