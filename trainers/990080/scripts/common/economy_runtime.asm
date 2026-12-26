[ENABLE]
aobscanmodule(hl_economy_context,HogwartsLegacy.exe,48 8D ?? ?? ?? ?? ?? F3 0F 10 B6 28 25 00 00)
aobscanregion(hl_economy_site,hl_economy_context+0x7,hl_economy_context+0xE,F3 0F 10 B6 28 25 00 00)
assert(hl_economy_site,F3 0F 10 B6 28 25 00 00)
alloc(hl_economy_mem,1024,hl_economy_site)
label(hl_economy_return)
label(hl_economy_done)
label(hl_economy_check_gain)
label(hl_economy_zero_cost)
label(hl_economy_gain_multiplier)

hl_economy_mem:
  movss xmm6,[rsi+0x2528]
  pushfq
  push rax
  mov rax,[hl_player]
  test rax,rax
  je hl_economy_done
  cmp rax,rsi
  jne hl_economy_done
  cmp dword ptr [hl_economy_zero_cost],1
  jne hl_economy_check_gain
  xorps xmm6,xmm6
hl_economy_check_gain:
  cmp dword ptr [hl_economy_gain_multiplier],0
  je hl_economy_done
  xorps xmm6,xmm6
  subss xmm6,[hl_economy_gain_multiplier]
hl_economy_done:
  pop rax
  popfq
  jmp hl_economy_return

align 4
hl_economy_zero_cost:
  dd 0
hl_economy_gain_multiplier:
  dd 0

hl_economy_site:
  jmp hl_economy_mem
  nop 3
hl_economy_return:

registersymbol(hl_economy_site)
registersymbol(hl_economy_zero_cost)
registersymbol(hl_economy_gain_multiplier)

[DISABLE]
hl_economy_site:
  db F3 0F 10 B6 28 25 00 00
unregistersymbol(hl_economy_gain_multiplier)
unregistersymbol(hl_economy_zero_cost)
unregistersymbol(hl_economy_site)
dealloc(hl_economy_mem)
