// Clear both source-observed timer fields when the game updates plant growth.
// Timer/value changes are not undone when the code hook is disabled.

[ENABLE]
aobscanmodule(hl_plant_scan,HogwartsLegacy.exe,41 0F 4D ?? 41 89 8A 08 01 00 00 C3)
aobscanregion(hl_plant_site,hl_plant_scan+4,hl_plant_scan+0xA,41 89 8A 08 01 00 00)
assert(hl_plant_site,41 89 8A 08 01 00 00)
alloc(hl_plant_mem,1024,hl_plant_site)
label(hl_plant_return)

hl_plant_mem:
  mov ecx,0
  mov [r10+0x100],ecx
  mov [r10+0x108],ecx
  jmp hl_plant_return

hl_plant_site:
  jmp hl_plant_mem
  nop 2
hl_plant_return:

registersymbol(hl_plant_site)

[DISABLE]
hl_plant_site:
  db 41 89 8A 08 01 00 00
unregistersymbol(hl_plant_site)
dealloc(hl_plant_mem)
