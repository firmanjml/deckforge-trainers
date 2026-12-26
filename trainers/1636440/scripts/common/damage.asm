[ENABLE]
alloc(sht_damage_mem,0x1000,sht_player_site)
label(sht_damage_entry)
label(sht_damage_original)
label(sht_damage_resume)
label(sht_damage_saved)
label(sht_damage_marker)
label(sht_damage_enemy)
label(sht_damage_one_hit)
label(sht_smallest_damage)
label(sht_lethal_damage)
label(sht_one_hit_kills)
label(sht_damage_multiplier)
label(sht_defense_multiplier)

sht_damage_mem:
sht_damage_entry:
  comiss xmm1,dword ptr [sht_smallest_damage]
  jbe sht_damage_original
  mov rax,[sht_player_pawn]
  test rax,rax
  je sht_damage_original
  cmp rax,rcx
  jne sht_damage_enemy
  cmp dword ptr [sht_defense_multiplier],0
  jle sht_damage_original
  divss xmm1,dword ptr [sht_defense_multiplier]
  jmp sht_damage_original

sht_damage_enemy:
  cmp dword ptr [sht_damage_multiplier],0
  jle sht_damage_one_hit
  mulss xmm1,dword ptr [sht_damage_multiplier]

sht_damage_one_hit:
  cmp dword ptr [sht_one_hit_kills],1
  jne sht_damage_original
  addss xmm1,dword ptr [sht_lethal_damage]

sht_damage_original: // filled in by detour.lua
  nop 0x10
  jmp qword ptr [sht_damage_resume]

align 0x10
sht_damage_resume:
  dq 0

sht_damage_saved:
  dq 0,0

sht_damage_marker:
  db 44 46 D1 F1

sht_smallest_damage:
  dd 0x3F800000

sht_lethal_damage:
  dd 0x497423F0

sht_one_hit_kills:
  dd 0

sht_damage_multiplier:
  dd 0

sht_defense_multiplier:
  dd 0

registersymbol(sht_damage_entry)
registersymbol(sht_damage_original)
registersymbol(sht_damage_resume)
registersymbol(sht_damage_saved)
registersymbol(sht_damage_marker)
registersymbol(sht_one_hit_kills)
registersymbol(sht_damage_multiplier)
registersymbol(sht_defense_multiplier)

[DISABLE]
// Finds the jump that detour.lua wrote and puts the original code back.
aobscanmodule(sht_damage_site,Townfall-Win64-Shipping.exe,E9 ?? ?? ?? ?? 44 46 D1 F1)
sht_damage_site:
  readmem(sht_damage_saved,16)

unregistersymbol(sht_defense_multiplier)
unregistersymbol(sht_damage_multiplier)
unregistersymbol(sht_one_hit_kills)
unregistersymbol(sht_damage_marker)
unregistersymbol(sht_damage_saved)
unregistersymbol(sht_damage_resume)
unregistersymbol(sht_damage_original)
unregistersymbol(sht_damage_entry)
dealloc(sht_damage_mem)
