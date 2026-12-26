[ENABLE]
aobscanmodule(acbf_damage_site,ACBlackFlag.exe,C5 FA 10 4B 20 88 ?? 24 ?? ?? 00 00 88 ?? 24)
assert(acbf_damage_site,C5 FA 10 4B 20)
alloc(acbf_damage_mem,0x1000,acbf_damage_site)
label(acbf_damage_health)
label(acbf_damage_enemy)
label(acbf_damage_one_hit)
label(acbf_damage_code)
label(acbf_damage_return)
label(acbf_damage_saved)
label(acbf_damage_kills)
label(acbf_damage_multiplier)
label(acbf_damage_defense)

acbf_damage_mem:
  cmp dword ptr [rbx+0x20],0x3F800000 // 1.0
  jle acbf_damage_code
  cmp dword ptr [acbf_player_hit],1
  jne acbf_damage_enemy
  cmp dword ptr [acbf_damage_defense],0
  jle acbf_damage_health
  fld dword ptr [rbx+0x20]
  fdiv dword ptr [acbf_damage_defense]
  fstp dword ptr [rbx+0x20]

acbf_damage_health:
  cmp dword ptr [acbf_infinite_health],1
  jne acbf_damage_code
  mov dword ptr [rbx+0x20],0
  jmp acbf_damage_code

acbf_damage_enemy:
  cmp dword ptr [acbf_damage_multiplier],0
  jle acbf_damage_one_hit
  fld dword ptr [rbx+0x20]
  fmul dword ptr [acbf_damage_multiplier]
  fstp dword ptr [rbx+0x20]

acbf_damage_one_hit:
  cmp dword ptr [acbf_damage_kills],1
  jne acbf_damage_code
  mov dword ptr [rbx+0x20],0x497423F0 // 999999.0

acbf_damage_code:
  readmem(acbf_damage_site,5)
  jmp acbf_damage_return

acbf_damage_saved:
  readmem(acbf_damage_site,5)

align 0x10
acbf_damage_kills:
  dd 0

acbf_damage_multiplier:
  dd 0

acbf_damage_defense:
  dd 0

acbf_damage_site:
  jmp acbf_damage_mem
acbf_damage_return:

registersymbol(acbf_damage_site)
registersymbol(acbf_damage_saved)
registersymbol(acbf_damage_kills)
registersymbol(acbf_damage_multiplier)
registersymbol(acbf_damage_defense)

[DISABLE]
acbf_damage_site:
  readmem(acbf_damage_saved,5)

unregistersymbol(acbf_damage_defense)
unregistersymbol(acbf_damage_multiplier)
unregistersymbol(acbf_damage_kills)
unregistersymbol(acbf_damage_saved)
unregistersymbol(acbf_damage_site)
dealloc(acbf_damage_mem)
