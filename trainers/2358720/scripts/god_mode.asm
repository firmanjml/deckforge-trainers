[ENABLE]
aobscanmodule(bmw_god_mode_scan,b1-Win64-Shipping.exe,8B ?? 10 49 8B CC 33 D2 E8 ?? ?? ?? ?? 85 C0 0F 85 ?? ?? 00 00 ?? 8B ?? 10 ?? 89)
aobscanregion(bmw_god_mode_site,bmw_god_mode_scan+0x3,bmw_god_mode_scan+0x7,49 8B CC 33 D2)
assert(bmw_god_mode_site,49 8B CC 33 D2)
alloc(bmw_god_mode_mem,0x1000,bmw_god_mode_site)
label(bmw_god_mode_code)
label(bmw_god_mode_return)
label(bmw_god_mode_saved)

bmw_god_mode_mem:
  cmp [bmw_player_actor],r12
  jne bmw_god_mode_code
  mov eax,1
  jmp bmw_god_mode_site+0xA

bmw_god_mode_code:
  readmem(bmw_god_mode_site,5)
  jmp bmw_god_mode_return

bmw_god_mode_saved:
  readmem(bmw_god_mode_site,5)

bmw_god_mode_site:
  jmp bmw_god_mode_mem
bmw_god_mode_return:

registersymbol(bmw_god_mode_site)
registersymbol(bmw_god_mode_saved)

[DISABLE]
bmw_god_mode_site:
  readmem(bmw_god_mode_saved,5)

unregistersymbol(bmw_god_mode_saved)
unregistersymbol(bmw_god_mode_site)
dealloc(bmw_god_mode_mem)
