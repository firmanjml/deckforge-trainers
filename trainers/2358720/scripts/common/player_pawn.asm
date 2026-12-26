[ENABLE]
aobscanmodule(bmw_player_pawn_scan,b1-Win64-Shipping.exe,41 8B 87 ?? ?? 00 00 C1 E8 04 A8 01 0F 84 ?? ?? 00 00 ?? 8B ?? ?? ?? 00 00 ?? 85 ?? 74)
aobscanregion(bmw_player_pawn_site,bmw_player_pawn_scan+0x7,bmw_player_pawn_scan+0xB,C1 E8 04 A8 01)
assert(bmw_player_pawn_site,C1 E8 04 A8 01)
alloc(bmw_player_pawn_mem,0x1000,bmw_player_pawn_site)
label(bmw_player_pawn_return)
label(bmw_player_pawn_saved)
label(bmw_player)

bmw_player_pawn_mem:
  mov [bmw_player],r15
  readmem(bmw_player_pawn_site,5)
  jmp bmw_player_pawn_return

bmw_player_pawn_saved:
  readmem(bmw_player_pawn_site,5)

align 0x10
bmw_player:
  dq 0

bmw_player_pawn_site:
  jmp bmw_player_pawn_mem
bmw_player_pawn_return:

registersymbol(bmw_player_pawn_site)
registersymbol(bmw_player_pawn_saved)
registersymbol(bmw_player)

[DISABLE]
// The memory stays mapped: code of other components can still read it.
bmw_player_pawn_site:
  readmem(bmw_player_pawn_saved,5)

unregistersymbol(bmw_player)
unregistersymbol(bmw_player_pawn_saved)
unregistersymbol(bmw_player_pawn_site)
