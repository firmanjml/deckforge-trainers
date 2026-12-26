[ENABLE]
aobscanmodule(hl_combat_damage_context,HogwartsLegacy.exe,48 8D ?? ?? ?? ?? ?? F3 0F 10 B7 D8 02 00 00)
aobscanregion(hl_combat_damage_site,hl_combat_damage_context+0x7,hl_combat_damage_context+0xE,F3 0F 10 B7 D8 02 00 00)
assert(hl_combat_damage_site,F3 0F 10 B7 D8 02 00 00)
alloc(hl_combat_damage_mem,1024,hl_combat_damage_site)
label(hl_combat_damage_return)
label(hl_combat_damage_done)
label(hl_combat_one_hit_check)
label(hl_combat_one_hit_enabled)
label(hl_combat_damage_multiplier)

hl_combat_damage_mem:
  movss xmm6,[rdi+0x2D8]
  pushfq
  push rax
  mov rax,[hl_player]
  test rax,rax
  je hl_combat_damage_done
  cmp [rdi+0x138],rax
  jne hl_combat_damage_done
  cmp dword ptr [hl_combat_damage_multiplier],0
  je hl_combat_one_hit_check
  mulss xmm6,[hl_combat_damage_multiplier]
hl_combat_one_hit_check:
  cmp dword ptr [hl_combat_one_hit_enabled],1
  jne hl_combat_damage_done
  mov eax,#50000
  cvtsi2ss xmm6,eax
hl_combat_damage_done:
  pop rax
  popfq
  jmp hl_combat_damage_return

align 4
hl_combat_one_hit_enabled:
  dd 0
hl_combat_damage_multiplier:
  dd (float)1.0

hl_combat_damage_site:
  jmp hl_combat_damage_mem
  nop 3
hl_combat_damage_return:
registersymbol(hl_combat_damage_site)
registersymbol(hl_combat_one_hit_enabled)
registersymbol(hl_combat_damage_multiplier)

[DISABLE]
hl_combat_damage_site:
  db F3 0F 10 B7 D8 02 00 00
unregistersymbol(hl_combat_damage_multiplier)
unregistersymbol(hl_combat_one_hit_enabled)
unregistersymbol(hl_combat_damage_site)
dealloc(hl_combat_damage_mem)
