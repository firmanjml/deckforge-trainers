[ENABLE]
aobscanmodule(hl_spell_context,HogwartsLegacy.exe,48 8D ?? ?? ?? ?? ?? F3 0F 10 B6 48 0B 00 00)
aobscanregion(hl_spell_site,hl_spell_context+0x7,hl_spell_context+0xE,F3 0F 10 B6 48 0B 00 00)
assert(hl_spell_site,F3 0F 10 B6 48 0B 00 00)
alloc(hl_spell_mem,1024,hl_spell_site)
label(hl_spell_done)
label(hl_spell_return)

hl_spell_mem:
  movss xmm6,[rsi+0xB48]
  pushfq
  push rax
  mov rax,[hl_player]
  test rax,rax
  je hl_spell_done
  cmp [rsi+0x138],rax
  jne hl_spell_done
  mov eax,#100
  cvtsi2ss xmm6,eax

hl_spell_done:
  pop rax
  popfq
  jmp hl_spell_return

hl_spell_site:
  jmp hl_spell_mem
  nop 3
hl_spell_return:

registersymbol(hl_spell_site)

[DISABLE]
hl_spell_site:
  db F3 0F 10 B6 48 0B 00 00
unregistersymbol(hl_spell_site)
dealloc(hl_spell_mem)
