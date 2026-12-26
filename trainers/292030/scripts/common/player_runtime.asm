[ENABLE]
aobscanmodule(w3_player_hook_site,witcher3.exe,C5 FA 10 74 90 04 EB ?? C7 ?? 00 00 80 BF)
assert(w3_player_hook_site,C5 FA 10 74 90 04)
alloc(w3_player_hook_mem,0x1000,w3_player_hook_site)
label(w3_player_hook_return)
label(w3_player_hook_code)
label(w3_health)
label(w3_stamina)
label(w3_adrenaline)
label(w3_toxicity)
label(w3_oxygen)
label(w3_player)

w3_player_hook_mem:
  mov [w3_player],rax
  cmp dword ptr [w3_health],0x1
  jne @f
  movss xmm6,[rax+0x4]
  movss [rax],xmm6
@@:
  cmp dword ptr [w3_stamina],0x1
  jne @f
  movss xmm6,[rax+0x10]
  movss [rax+0xC],xmm6
@@:
  cmp dword ptr [w3_toxicity],0x1
  jne @f
  mov dword ptr [rax+0x18],0x0
@@:
  cmp dword ptr [w3_adrenaline],0x1
  jne @f
  movss xmm6,[rax+0x28]
  movss [rax+0x24],xmm6
@@:
  cmp dword ptr [w3_oxygen],0x1
  jne w3_player_hook_code
  movss xmm6,[rax+0x34]
  movss [rax+0x30],xmm6

w3_player_hook_code:
  movss xmm6,[rax+rdx*4+0x4]
  jmp w3_player_hook_return

align 0x10
w3_health:
  dd 0

w3_stamina:
  dd 0

w3_adrenaline:
  dd 0

w3_toxicity:
  dd 0

w3_oxygen:
  dd 0

align 0x10
w3_player:
  dq 0

w3_player_hook_site:
  jmp w3_player_hook_mem
  nop 0x1
w3_player_hook_return:
registersymbol(w3_player_hook_site)
registersymbol(w3_health)
registersymbol(w3_stamina)
registersymbol(w3_adrenaline)
registersymbol(w3_toxicity)
registersymbol(w3_oxygen)
registersymbol(w3_player)

[DISABLE]
w3_player_hook_site:
  db C5 FA 10 74 90 04
unregistersymbol(w3_player)
unregistersymbol(w3_oxygen)
unregistersymbol(w3_toxicity)
unregistersymbol(w3_adrenaline)
unregistersymbol(w3_stamina)
unregistersymbol(w3_health)
unregistersymbol(w3_player_hook_site)
dealloc(w3_player_hook_mem)
