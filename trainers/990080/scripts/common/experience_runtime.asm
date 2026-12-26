// No trainer/game executable was run. Changes apply when XP is gained.

[ENABLE]
aobscanmodule(hl_exp_site,HogwartsLegacy.exe,F3 0F 10 81 08 24 00 00 C3)
assert(hl_exp_site,F3 0F 10 81 08 24 00 00)
alloc(hl_exp_mem,1024,hl_exp_site)
label(hl_exp_return)
label(hl_exp_done)
label(hl_exp_check_infinite)
label(hl_exp_infinite)
label(hl_exp_multiplier)

hl_exp_mem:
  movss xmm0,[rcx+0x2408]
  pushfq
  push rax
  mov rax,[hl_player]
  test rax,rax
  je hl_exp_done
  cmp rax,rcx
  jne hl_exp_done
  cmp dword ptr [hl_exp_multiplier],0
  je hl_exp_check_infinite
  mulss xmm0,[hl_exp_multiplier]
hl_exp_check_infinite:
  cmp dword ptr [hl_exp_infinite],1
  jne hl_exp_done
  mov eax,#100000
  cvtsi2ss xmm0,eax
hl_exp_done:
  pop rax
  popfq
  jmp hl_exp_return

align 4
hl_exp_infinite:
  dd 0
hl_exp_multiplier:
  dd 0

hl_exp_site:
  jmp hl_exp_mem
  nop 3
hl_exp_return:

registersymbol(hl_exp_site)
registersymbol(hl_exp_infinite)
registersymbol(hl_exp_multiplier)

[DISABLE]
hl_exp_site:
  db F3 0F 10 81 08 24 00 00
unregistersymbol(hl_exp_multiplier)
unregistersymbol(hl_exp_infinite)
unregistersymbol(hl_exp_site)
dealloc(hl_exp_mem)
