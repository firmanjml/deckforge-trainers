[ENABLE]
aobscanmodule(hl_combat_player_speed_site,HogwartsLegacy.exe,F3 0F 10 8B B4 00 00 00 EB ?? F3 0F 10 ?? ?? ?? ?? ?? ?? 8B ?? ?? ?? 8B ?? F3 0F 59 ?? ?? 8B ?? ?? 8B ?? FF 90)
assert(hl_combat_player_speed_site,F3 0F 10 8B B4 00 00 00)
alloc(hl_combat_player_speed_mem,1024,hl_combat_player_speed_site)
label(hl_combat_player_speed_return)
label(hl_combat_player_speed_done)
label(hl_combat_player_speed_apply)
label(hl_combat_player_speed)

hl_combat_player_speed_mem:
  movss xmm1,[rbx+0xB4]
  pushfq
  push rax
  cmp dword ptr [hl_combat_player_speed],0
  je hl_combat_player_speed_done
  mov rax,[hl_player]
  test rax,rax
  je hl_combat_player_speed_done
  cmp rax,rbx
  je hl_combat_player_speed_apply
  cmp rax,[rbx+0x20]
  jne hl_combat_player_speed_done
hl_combat_player_speed_apply:
  mulss xmm1,[hl_combat_player_speed]
hl_combat_player_speed_done:
  pop rax
  popfq
  jmp hl_combat_player_speed_return

align 4
hl_combat_player_speed:
  dd (float)1.0

hl_combat_player_speed_site:
  jmp hl_combat_player_speed_mem
  nop 3
hl_combat_player_speed_return:
registersymbol(hl_combat_player_speed_site)
registersymbol(hl_combat_player_speed)

[DISABLE]
hl_combat_player_speed_site:
  db F3 0F 10 8B B4 00 00 00
unregistersymbol(hl_combat_player_speed)
unregistersymbol(hl_combat_player_speed_site)
dealloc(hl_combat_player_speed_mem)
