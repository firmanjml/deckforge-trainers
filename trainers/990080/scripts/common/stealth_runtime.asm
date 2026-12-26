// The source writes [player+0x3A20]. Guard its exact getter and expose its
// operand to a Lua resolver; JSON freezes the pawn byte with restoreOnDisable.
// This avoids leaving the source's persistent field modification behind.
[ENABLE]
aobscanmodule(hl_combat_stealth_site,HogwartsLegacy.exe,0F B6 81 20 3A 00 00 C3)
assert(hl_combat_stealth_site,0F B6 81 20 3A 00 00)
registersymbol(hl_combat_stealth_site)

[DISABLE]
unregistersymbol(hl_combat_stealth_site)
