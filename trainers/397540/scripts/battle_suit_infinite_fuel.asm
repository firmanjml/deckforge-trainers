[ENABLE]
aobscanmodule(bl3_battle_suit_infinite_fuel_site,Borderlands3.exe,0F 2F 83 ?? ?? 00 00 0F B6 83 ?? ?? 00 00 0F 87 ?? ?? 00 00 84 C0 0F 85)
aobscanmodule(bl3_battle_suit_infinite_fuel_ref,Borderlands3.exe,F3 0F 11 ?? ?? ?? 00 00 45 84 C0 0F 85 ?? ?? ?? ?? 0F 2E ?? ?? ?? 00 00 75)
assert(bl3_battle_suit_infinite_fuel_site,0F 2F 83 ?? ?? 00 00)
alloc(bl3_battle_suit_infinite_fuel_mem,0x1000,bl3_battle_suit_infinite_fuel_site)
label(bl3_battle_suit_infinite_fuel_return)
label(bl3_battle_suit_infinite_fuel_saved)

bl3_battle_suit_infinite_fuel_mem:
  db C7 81 // mov dword ptr [rcx], 0x461c3c00 <r1>
  readmem(bl3_battle_suit_infinite_fuel_ref+0x4,2)
  db 00 00 00 3C 1C 46
  db 0F 2F 83 // comiss xmm0, dword ptr [rbx] <s1>
  readmem(bl3_battle_suit_infinite_fuel_site+0x3,2)
  db 00 00
  jmp bl3_battle_suit_infinite_fuel_return

bl3_battle_suit_infinite_fuel_saved:
  readmem(bl3_battle_suit_infinite_fuel_site,7)

bl3_battle_suit_infinite_fuel_site:
  jmp bl3_battle_suit_infinite_fuel_mem
  nop 0x2
bl3_battle_suit_infinite_fuel_return:

registersymbol(bl3_battle_suit_infinite_fuel_site)
registersymbol(bl3_battle_suit_infinite_fuel_saved)

[DISABLE]
bl3_battle_suit_infinite_fuel_site:
  readmem(bl3_battle_suit_infinite_fuel_saved,7)

unregistersymbol(bl3_battle_suit_infinite_fuel_saved)
unregistersymbol(bl3_battle_suit_infinite_fuel_site)
dealloc(bl3_battle_suit_infinite_fuel_mem)
