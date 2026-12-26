[ENABLE]
aobscanmodule(hl_combat_stealth_site,HogwartsLegacy.exe,0F B6 81 20 3A 00 00 C3)
assert(hl_combat_stealth_site,0F B6 81 20 3A 00 00)
registersymbol(hl_combat_stealth_site)

[DISABLE]
unregistersymbol(hl_combat_stealth_site)
