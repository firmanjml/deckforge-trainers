[ENABLE]
aobscanmodule(bmw_god_mode_alternate_site,b1-Win64-Shipping.exe,48 8B CB 33 D2 E8 ?? ?? ?? ?? 85 C0 0F 85 ?? ?? 00 00 ?? 8B ?? 24 10 ?? 89 ?? ?? ?? ?? ?? ?? 89 ?? ?? ?? ?? ?? ?? 85)
assert(bmw_god_mode_alternate_site,48 8B CB 33 D2)
alloc(bmw_god_mode_alternate_mem,0x1000,bmw_god_mode_alternate_site)
label(bmw_god_mode_alternate_code)
label(bmw_god_mode_alternate_return)
label(bmw_god_mode_alternate_saved)

bmw_god_mode_alternate_mem:
  cmp [bmw_player_actor],rbx
  jne bmw_god_mode_alternate_code
  mov eax,1
  jmp bmw_god_mode_alternate_site+0xA

bmw_god_mode_alternate_code:
  readmem(bmw_god_mode_alternate_site,5)
  jmp bmw_god_mode_alternate_return

bmw_god_mode_alternate_saved:
  readmem(bmw_god_mode_alternate_site,5)

bmw_god_mode_alternate_site:
  jmp bmw_god_mode_alternate_mem
bmw_god_mode_alternate_return:

registersymbol(bmw_god_mode_alternate_site)
registersymbol(bmw_god_mode_alternate_saved)

[DISABLE]
bmw_god_mode_alternate_site:
  readmem(bmw_god_mode_alternate_saved,5)

unregistersymbol(bmw_god_mode_alternate_saved)
unregistersymbol(bmw_god_mode_alternate_site)
dealloc(bmw_god_mode_alternate_mem)
