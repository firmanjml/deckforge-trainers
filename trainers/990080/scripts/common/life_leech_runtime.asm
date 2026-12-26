[ENABLE]
aobscanmodule(hl_combat_leech_context,HogwartsLegacy.exe,48 8D ?? ?? ?? ?? ?? F3 0F 10 B6 C8 06 00 00)
aobscanregion(hl_combat_leech_site,hl_combat_leech_context+0x7,hl_combat_leech_context+0xE,F3 0F 10 B6 C8 06 00 00)
assert(hl_combat_leech_site,F3 0F 10 B6 C8 06 00 00)
alloc(hl_combat_leech_mem,1024,hl_combat_leech_site)
label(hl_combat_leech_return)
label(hl_combat_leech_done)
label(hl_combat_life_leech_percent)
label(hl_combat_leech_hundred)

hl_combat_leech_mem:
  movss xmm6,[rsi+0x6C8]
  pushfq
  push rax
  mov rax,[hl_player]
  test rax,rax
  je hl_combat_leech_done
  cmp [rsi+0x138],rax
  jne hl_combat_leech_done
  cmp dword ptr [hl_combat_life_leech_percent],0
  je hl_combat_leech_done
  movss xmm6,[hl_combat_life_leech_percent]
  divss xmm6,[hl_combat_leech_hundred]
hl_combat_leech_done:
  pop rax
  popfq
  jmp hl_combat_leech_return

align 4
hl_combat_life_leech_percent:
  dd (float)0.0
hl_combat_leech_hundred:
  dd (float)100.0

hl_combat_leech_site:
  jmp hl_combat_leech_mem
  nop 3
hl_combat_leech_return:
registersymbol(hl_combat_leech_site)
registersymbol(hl_combat_life_leech_percent)

[DISABLE]
hl_combat_leech_site:
  db F3 0F 10 B6 C8 06 00 00
unregistersymbol(hl_combat_life_leech_percent)
unregistersymbol(hl_combat_leech_site)
dealloc(hl_combat_leech_mem)
