[ENABLE]
aobscanmodule(hl_plant_site,HogwartsLegacy.exe,41 89 85 08 01 00 00 ?? 3B ?? ?? ?? ?? ?? 0F 85 ?? ?? ?? ?? E8)
assert(hl_plant_site,41 89 85 08 01 00 00)
alloc(hl_plant_mem,1024,hl_plant_site)
label(hl_plant_return)

hl_plant_mem:
  mov eax,0
  mov [r13+0x100],eax
  mov [r13+0x108],eax
  jmp hl_plant_return

hl_plant_site:
  jmp hl_plant_mem
  nop 2
hl_plant_return:

registersymbol(hl_plant_site)

[DISABLE]
hl_plant_site:
  db 41 89 85 08 01 00 00
unregistersymbol(hl_plant_site)
dealloc(hl_plant_mem)
