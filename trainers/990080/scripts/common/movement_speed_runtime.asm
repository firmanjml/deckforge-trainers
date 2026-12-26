[ENABLE]
aobscanmodule(hl_combat_movement_context,HogwartsLegacy.exe,41 89 ?? 24 ?? F3 0F 10 07 0F 54 C1 0F 2F ?? 0F 87 ?? ?? 00 00 F3 0F 10 ?? 04)
aobscanregion(hl_combat_movement_site,hl_combat_movement_context+5,hl_combat_movement_context+0xB,F3 0F 10 07 0F 54 C1)
assert(hl_combat_movement_site,F3 0F 10 07 0F 54 C1)
alloc(hl_combat_movement_mem,1024,hl_combat_movement_site)
label(hl_combat_movement_return)
label(hl_combat_movement_original)
label(hl_combat_movement_speed)

hl_combat_movement_mem:
  pushfq
  push rax
  cmp dword ptr [hl_combat_movement_speed],0
  je hl_combat_movement_original
  mov rax,[hl_player]
  test rax,rax
  je hl_combat_movement_original
  cmp [rdi+0x84],rax
  jne hl_combat_movement_original
  movss xmm0,[rdi]
  mulss xmm0,[hl_combat_movement_speed]
  movss [rdi],xmm0
  movss xmm0,[rdi+4]
  mulss xmm0,[hl_combat_movement_speed]
  movss [rdi+4],xmm0
hl_combat_movement_original:
  pop rax
  popfq
  movss xmm0,[rdi]
  db 0F 54 C1 // andps xmm0,xmm1
  jmp hl_combat_movement_return

align 4
hl_combat_movement_speed:
  dd (float)1.0

hl_combat_movement_site:
  jmp hl_combat_movement_mem
  nop 2
hl_combat_movement_return:
registersymbol(hl_combat_movement_site)
registersymbol(hl_combat_movement_speed)

[DISABLE]
hl_combat_movement_site:
  db F3 0F 10 07 0F 54 C1
unregistersymbol(hl_combat_movement_speed)
unregistersymbol(hl_combat_movement_site)
dealloc(hl_combat_movement_mem)
