[ENABLE]
aobscanmodule(ac4_ship_damage_site,AC4BFSP.exe,D9 81 D0 00 00 00 C3 CC CC)
assert(ac4_ship_damage_site,D9 81 D0 00 00 00)
alloc(ac4_ship_damage_mem,0x1000,ac4_ship_damage_site)
label(ac4_ship_damage_at_1d)
label(ac4_ship_damage_at_3c)
label(ac4_ship_damage_return)
label(ac4_infinite_ship_health)
label(ac4_one_hit_ships)

ac4_ship_damage_mem:
  cmp dword ptr [ac4_ship],ecx
  jne ac4_ship_damage_at_1d
  cmp dword ptr [ac4_infinite_ship_health],1
  jne ac4_ship_damage_at_3c
  mov dword ptr [ecx+0xd0],0x4b18967f
  jmp ac4_ship_damage_at_3c

ac4_ship_damage_at_1d:
  cmp dword ptr [ac4_one_hit_ships],1
  jne ac4_ship_damage_at_3c
  cmp dword ptr [ecx+0xd0],0x40200000
  jle ac4_ship_damage_at_3c
  mov dword ptr [ecx+0xd0],0x3f000000

ac4_ship_damage_at_3c:
  fld dword ptr [ecx+0xd0]
  jmp ac4_ship_damage_return

align 0x10
ac4_infinite_ship_health:
  dd 0

ac4_one_hit_ships:
  dd 0

ac4_ship_damage_site:
  jmp ac4_ship_damage_mem
  nop 0x1
ac4_ship_damage_return:

registersymbol(ac4_ship_damage_site)
registersymbol(ac4_infinite_ship_health)
registersymbol(ac4_one_hit_ships)

[DISABLE]
ac4_ship_damage_site:
  db D9 81 D0 00 00 00

unregistersymbol(ac4_one_hit_ships)
unregistersymbol(ac4_infinite_ship_health)
unregistersymbol(ac4_ship_damage_site)
dealloc(ac4_ship_damage_mem)
