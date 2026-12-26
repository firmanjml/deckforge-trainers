[ENABLE]
aobscanmodule(acbf_damage_alternate_site,ACBlackFlag.exe,C4 C1 7A 10 4F 20 88 ?? 24 ?? ?? 00 00 88 ?? 24)
assert(acbf_damage_alternate_site,C4 C1 7A 10 4F 20)
alloc(acbf_damage_alternate_mem,0x1000,acbf_damage_alternate_site)
label(acbf_damage_alternate_health)
label(acbf_damage_alternate_enemy)
label(acbf_damage_alternate_one_hit)
label(acbf_damage_alternate_code)
label(acbf_damage_alternate_return)
label(acbf_damage_alternate_saved)
label(acbf_damage_alternate_kills)
label(acbf_damage_alternate_multiplier)
label(acbf_damage_alternate_defense)

acbf_damage_alternate_mem:
  cmp dword ptr [r15+0x20],0x3F800000 // 1.0
  jle acbf_damage_alternate_code
  cmp dword ptr [acbf_player_hit],1
  jne acbf_damage_alternate_enemy
  cmp dword ptr [acbf_damage_alternate_defense],0
  jle acbf_damage_alternate_health
  fld dword ptr [r15+0x20]
  fdiv dword ptr [acbf_damage_alternate_defense]
  fstp dword ptr [r15+0x20]

acbf_damage_alternate_health:
  cmp dword ptr [acbf_infinite_health],1
  jne acbf_damage_alternate_code
  mov dword ptr [r15+0x20],0
  jmp acbf_damage_alternate_code

acbf_damage_alternate_enemy:
  cmp dword ptr [acbf_damage_alternate_multiplier],0
  jle acbf_damage_alternate_one_hit
  fld dword ptr [r15+0x20]
  fmul dword ptr [acbf_damage_alternate_multiplier]
  fstp dword ptr [r15+0x20]

acbf_damage_alternate_one_hit:
  cmp dword ptr [acbf_damage_alternate_kills],1
  jne acbf_damage_alternate_code
  mov dword ptr [r15+0x20],0x497423F0 // 999999.0

acbf_damage_alternate_code:
  readmem(acbf_damage_alternate_site,6)
  jmp acbf_damage_alternate_return

acbf_damage_alternate_saved:
  readmem(acbf_damage_alternate_site,6)

align 0x10
acbf_damage_alternate_kills:
  dd 0

acbf_damage_alternate_multiplier:
  dd 0

acbf_damage_alternate_defense:
  dd 0

acbf_damage_alternate_site:
  jmp acbf_damage_alternate_mem
  nop 0x1
acbf_damage_alternate_return:

registersymbol(acbf_damage_alternate_site)
registersymbol(acbf_damage_alternate_saved)
registersymbol(acbf_damage_alternate_kills)
registersymbol(acbf_damage_alternate_multiplier)
registersymbol(acbf_damage_alternate_defense)

[DISABLE]
acbf_damage_alternate_site:
  readmem(acbf_damage_alternate_saved,6)

unregistersymbol(acbf_damage_alternate_defense)
unregistersymbol(acbf_damage_alternate_multiplier)
unregistersymbol(acbf_damage_alternate_kills)
unregistersymbol(acbf_damage_alternate_saved)
unregistersymbol(acbf_damage_alternate_site)
dealloc(acbf_damage_alternate_mem)
