[ENABLE]
aobscanmodule(sht_infinite_weapon_durability_scan,Townfall-Win64-Shipping.exe,F3 0F 10 ?? ?? ?? ?? ?? EB ?? F3 0F 10 70 1C)
aobscanregion(sht_infinite_weapon_durability_site,sht_infinite_weapon_durability_scan+0xA,sht_infinite_weapon_durability_scan+0xE,F3 0F 10 70 1C)
assert(sht_infinite_weapon_durability_site,F3 0F 10 70 1C)
alloc(sht_infinite_weapon_durability_mem,0x1000,sht_infinite_weapon_durability_site)
label(sht_infinite_weapon_durability_code)
label(sht_infinite_weapon_durability_return)
label(sht_infinite_weapon_durability_saved)

sht_infinite_weapon_durability_mem:
  cmp dword ptr [rax+0x1C],0
  jl sht_infinite_weapon_durability_code
  mov dword ptr [rax+0x1C],0x4479C000 // 999.0

sht_infinite_weapon_durability_code:
  readmem(sht_infinite_weapon_durability_site,5)
  jmp sht_infinite_weapon_durability_return

sht_infinite_weapon_durability_saved:
  readmem(sht_infinite_weapon_durability_site,5)

sht_infinite_weapon_durability_site:
  jmp sht_infinite_weapon_durability_mem
sht_infinite_weapon_durability_return:

registersymbol(sht_infinite_weapon_durability_site)
registersymbol(sht_infinite_weapon_durability_saved)

[DISABLE]
sht_infinite_weapon_durability_site:
  readmem(sht_infinite_weapon_durability_saved,5)

unregistersymbol(sht_infinite_weapon_durability_saved)
unregistersymbol(sht_infinite_weapon_durability_site)
dealloc(sht_infinite_weapon_durability_mem)
