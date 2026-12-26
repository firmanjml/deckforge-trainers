[ENABLE]
aobscanmodule(acbf_ship_damage_scan,ACBlackFlag.exe,48 89 F1 E8 ?? ?? ?? ?? ?? ?? 7A 10 ?? ?? ?? 7A 10 ?? ?? C5 FA 10 48 20 C5 EA 5C D8)
aobscanregion(acbf_ship_damage_site,acbf_ship_damage_scan+0x13,acbf_ship_damage_scan+0x17,C5 FA 10 48 20)
assert(acbf_ship_damage_site,C5 FA 10 48 20)
alloc(acbf_ship_damage_mem,0x1000,acbf_ship_damage_site)
label(acbf_ship_damage_health)
label(acbf_ship_damage_enemy)
label(acbf_ship_damage_one_hit)
label(acbf_ship_damage_code)
label(acbf_ship_damage_return)
label(acbf_ship_damage_saved)
label(acbf_ship_large_value)
label(acbf_player_ship)
label(acbf_ship_infinite_health)
label(acbf_ship_one_hit_kills)
label(acbf_ship_damage_multiplier)
label(acbf_ship_defense_multiplier)

acbf_ship_damage_mem:
  push rdx
  test rsi,rsi
  je acbf_ship_damage_code
  cmp dword ptr [rax+0x20],0x3F800000 // 1.0
  jle acbf_ship_damage_code
  mov rdx,[acbf_player_ship]
  cmp [rsi+8],rdx
  jne acbf_ship_damage_enemy
  cmp dword ptr [acbf_ship_defense_multiplier],0
  jle acbf_ship_damage_health
  fld dword ptr [rax+0x20]
  fdiv dword ptr [acbf_ship_defense_multiplier]
  fstp dword ptr [rax+0x20]

acbf_ship_damage_health:
  cmp dword ptr [acbf_ship_infinite_health],1
  jne acbf_ship_damage_code
  movss xmm0,dword ptr [acbf_ship_large_value]
  mov dword ptr [rax+0x20],0x3DCCCCCD // 0.1
  jmp acbf_ship_damage_code

acbf_ship_damage_enemy:
  cmp dword ptr [acbf_ship_damage_multiplier],0
  jle acbf_ship_damage_one_hit
  fld dword ptr [rax+0x20]
  fmul dword ptr [acbf_ship_damage_multiplier]
  fstp dword ptr [rax+0x20]

acbf_ship_damage_one_hit:
  cmp dword ptr [acbf_ship_one_hit_kills],1
  jne acbf_ship_damage_code
  mov dword ptr [rax+0x20],0x497423F0 // 999999.0

acbf_ship_damage_code:
  pop rdx
  readmem(acbf_ship_damage_site,5)
  jmp acbf_ship_damage_return

acbf_ship_damage_saved:
  readmem(acbf_ship_damage_site,5)

align 0x10
acbf_ship_large_value:
  dd 0x497423F0

acbf_player_ship:
  dq 0

acbf_ship_infinite_health:
  dd 0

acbf_ship_one_hit_kills:
  dd 0

acbf_ship_damage_multiplier:
  dd 0

acbf_ship_defense_multiplier:
  dd 0

acbf_ship_damage_site:
  jmp acbf_ship_damage_mem
acbf_ship_damage_return:

registersymbol(acbf_ship_damage_site)
registersymbol(acbf_ship_damage_saved)
registersymbol(acbf_player_ship)
registersymbol(acbf_ship_infinite_health)
registersymbol(acbf_ship_one_hit_kills)
registersymbol(acbf_ship_damage_multiplier)
registersymbol(acbf_ship_defense_multiplier)

[DISABLE]
acbf_ship_damage_site:
  readmem(acbf_ship_damage_saved,5)

unregistersymbol(acbf_ship_defense_multiplier)
unregistersymbol(acbf_ship_damage_multiplier)
unregistersymbol(acbf_ship_one_hit_kills)
unregistersymbol(acbf_ship_infinite_health)
unregistersymbol(acbf_player_ship)
unregistersymbol(acbf_ship_damage_saved)
unregistersymbol(acbf_ship_damage_site)
dealloc(acbf_ship_damage_mem)
