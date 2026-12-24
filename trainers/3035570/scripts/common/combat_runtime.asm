[ENABLE]
aobscanmodule(acm_player_aobplayer,ACMirage.exe,8B BB 68 01 00 00 0F 85 ?? ?? 00 00 85 FF 78 ?? 8B ?? ?? ?? 00 00 3D)
assert(acm_player_aobplayer,8B BB 68 01 00 00)
alloc(acm_player_newmem,$1000,acm_player_aobplayer)
label(acm_player_code)
label(acm_player_return)
label(acm_health_on)
registersymbol(acm_health_on)
label(acm_player_identity)
registersymbol(acm_player_identity)

acm_player_newmem:
  pushfq
  lea rdi,[rbx+0x168]
  push qword ptr [rdi-40]
  pop qword ptr [acm_player_identity]
  cmp dword ptr [acm_health_on],1
  jne acm_player_code
  mov dword ptr [rdi],#9999999
acm_player_code:
  mov edi,[rdi]
  popfq
  jmp acm_player_return


acm_health_on:
dd 0


acm_player_identity:
dq 0

acm_player_aobplayer:
  jmp acm_player_newmem
  nop
acm_player_return:
registersymbol(acm_player_aobplayer)

aobscanmodule(acm_damage_site,ACMirage.exe,89 5D D0 48 8D 4D 80 E8 ?? ?? ?? ?? 8B ?? ?? 85 ?? 7E ?? 8B ?? ?? ?? 8B ?? 41 2B 86 68 01 00 00)
assert(acm_damage_site,89 5D D0 48 8D 4D 80)
alloc(acm_damage_mem,0x1000,acm_damage_site)
label(acm_damage_return)
label(acm_damage_done)
label(acm_damage_enemy)
label(acm_damage_ohk)
label(acm_damage_stun)
label(acm_one_hit_kill)
label(acm_one_hit_stun)
label(acm_damage_multiplier)
label(acm_defense_multiplier)
acm_damage_mem:
  db 89 5D D0 48 8D 4D 80
  pushfq
  push rax
  push rbx
  lea rax,[r14+0x168]
  cmp dword ptr [rax],1
  jle acm_damage_done
  mov rbx,[acm_player_identity]
  test rbx,rbx
  je acm_damage_done
  cmp [rcx],rbx
  jne acm_damage_enemy
  cmp dword ptr [acm_defense_multiplier],0
  je acm_damage_done
  fild dword ptr [rax]
  fdiv dword ptr [acm_defense_multiplier]
  fist dword ptr [rax]
  fistp dword ptr [rax+08]
  jmp acm_damage_done
acm_damage_enemy:
  cmp dword ptr [acm_damage_multiplier],0
  je acm_damage_ohk
  fild dword ptr [rax]
  fmul dword ptr [acm_damage_multiplier]
  fist dword ptr [rax]
  fistp dword ptr [rax+08]
acm_damage_ohk:
  mov ebx,#999999
  cmp dword ptr [acm_one_hit_kill],1
  jne acm_damage_stun
  mov [rax],ebx
  mov [rax+08],ebx
acm_damage_stun:
  cmp dword ptr [acm_one_hit_stun],1
  jne acm_damage_done
  mov [rax+04],ebx
acm_damage_done:
  pop rbx
  pop rax
  popfq
  jmp acm_damage_return
align 0x10
acm_one_hit_stun:
  dd 0
acm_one_hit_kill:
  dd 0
acm_damage_multiplier:
  dd 0
acm_defense_multiplier:
  dd 0
acm_damage_site:
  jmp acm_damage_mem
  nop 2
acm_damage_return:
registersymbol(acm_damage_site)
registersymbol(acm_one_hit_kill)
registersymbol(acm_one_hit_stun)
registersymbol(acm_damage_multiplier)
registersymbol(acm_defense_multiplier)

[DISABLE]
acm_damage_site:
  db 89 5D D0 48 8D 4D 80
unregistersymbol(acm_damage_site)
unregistersymbol(acm_one_hit_kill)
unregistersymbol(acm_one_hit_stun)
unregistersymbol(acm_damage_multiplier)
unregistersymbol(acm_defense_multiplier)
dealloc(acm_damage_mem)

acm_player_aobplayer:
  db 8B BB 68 01 00 00
unregistersymbol(acm_health_on)
unregistersymbol(acm_player_identity)
unregistersymbol(acm_player_aobplayer)
dealloc(acm_player_newmem)
