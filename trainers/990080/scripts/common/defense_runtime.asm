[ENABLE]
aobscanmodule(hl_combat_defense_context,HogwartsLegacy.exe,48 8D ?? ?? ?? ?? ?? F3 0F 10 B7 F8 03 00 00)
aobscanregion(hl_combat_defense_site,hl_combat_defense_context+0x7,hl_combat_defense_context+0xE,F3 0F 10 B7 F8 03 00 00)
assert(hl_combat_defense_site,F3 0F 10 B7 F8 03 00 00)
alloc(hl_combat_defense_mem,1024,hl_combat_defense_site)
label(hl_combat_defense_return)
label(hl_combat_defense_done)
label(hl_combat_defense_multiplier)

hl_combat_defense_mem:
  movss xmm6,[rdi+0x3F8]
  pushfq
  push rax
  mov rax,[hl_player]
  test rax,rax
  je hl_combat_defense_done
  cmp [rdi+0x138],rax
  jne hl_combat_defense_done
  cmp dword ptr [hl_combat_defense_multiplier],0
  jle hl_combat_defense_done
  divss xmm6,[hl_combat_defense_multiplier]
hl_combat_defense_done:
  pop rax
  popfq
  jmp hl_combat_defense_return

align 4
hl_combat_defense_multiplier:
  dd (float)1.0

hl_combat_defense_site:
  jmp hl_combat_defense_mem
  nop 3
hl_combat_defense_return:
registersymbol(hl_combat_defense_site)
registersymbol(hl_combat_defense_multiplier)

[DISABLE]
hl_combat_defense_site:
  db F3 0F 10 B7 F8 03 00 00
unregistersymbol(hl_combat_defense_multiplier)
unregistersymbol(hl_combat_defense_site)
dealloc(hl_combat_defense_mem)
