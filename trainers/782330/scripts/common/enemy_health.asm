[ENABLE]
aobscanmodule(doom_enemy_health_site,DOOMEternalx64vk.exe,F3 0F 10 41 44 0F 57 C9 F3 0F 58 C1 F3 0F 58 81 ?? 00 00 00 C3)
assert(doom_enemy_health_site,F3 0F 10 41 44)
alloc(doom_enemy_health_mem,0x1000,doom_enemy_health_site)
label(doom_enemy_health_at_26)
label(doom_enemy_health_at_34)
label(doom_enemy_health_return)
label(doom_one_hit_kill)

doom_enemy_health_mem:
  push rax
  mov rax,qword ptr [doom_player]
  cmp rcx,rax
  je doom_enemy_health_at_34
  cmp dword ptr [doom_one_hit_kill],1
  jne doom_enemy_health_at_34
  mov eax,0x3f000000
  cmp dword ptr [rcx+0x44],eax
  jle doom_enemy_health_at_26
  mov dword ptr [rcx+0x44],eax

doom_enemy_health_at_26:
  db 39 81 // cmp dword ptr [rcx], eax <s1>
  readmem(doom_enemy_health_site+0x10,2)
  db 00 00
  jle doom_enemy_health_at_34
  db 89 81 // mov dword ptr [rcx], eax <s1>
  readmem(doom_enemy_health_site+0x10,2)
  db 00 00

doom_enemy_health_at_34:
  pop rax
  movss xmm0,dword ptr [rcx+0x44]
  jmp doom_enemy_health_return

align 0x10
doom_one_hit_kill:
  dd 0

doom_enemy_health_site:
  jmp doom_enemy_health_mem
doom_enemy_health_return:

registersymbol(doom_enemy_health_site)
registersymbol(doom_one_hit_kill)

[DISABLE]
doom_enemy_health_site:
  db F3 0F 10 41 44

unregistersymbol(doom_one_hit_kill)
unregistersymbol(doom_enemy_health_site)
dealloc(doom_enemy_health_mem)
