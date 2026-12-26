[ENABLE]
aobscanmodule(bl3_damage_site,Borderlands3.exe,0F 28 F9 4C 8B F1 48 85 ?? 75 ?? E8 ?? ?? ?? ?? 48 ?? ?? 48 85 C0 0F 84)
assert(bl3_damage_site,0F 28 F9 4C 8B F1)
alloc(bl3_damage_mem,0x1000,bl3_damage_site)
label(bl3_damage_at_22)
label(bl3_damage_at_38)
label(bl3_damage_at_49)
label(bl3_damage_return)
label(bl3_super_damage)
label(bl3_damage_to_enemies)
label(bl3_damage_to_player)

bl3_damage_mem:
  mov r14,bl3_player
  cmp qword ptr [r14],rcx
  jne bl3_damage_at_22
  cmp dword ptr [bl3_damage_to_player],0
  je bl3_damage_at_49
  mulss xmm1,dword ptr [bl3_damage_to_player]
  jmp bl3_damage_at_49

bl3_damage_at_22:
  cmp dword ptr [bl3_super_damage],1
  jne bl3_damage_at_38
  mov r14d,0xf423f
  cvtsi2ss xmm1,r14d
  jmp bl3_damage_at_49

bl3_damage_at_38:
  cmp dword ptr [bl3_damage_to_enemies],0
  je bl3_damage_at_49
  mulss xmm1,dword ptr [bl3_damage_to_enemies]

bl3_damage_at_49:
  movaps xmm7,xmm1
  mov r14,rcx
  jmp bl3_damage_return

align 0x10
bl3_super_damage:
  dd 0

bl3_damage_to_enemies:
  dd 0

bl3_damage_to_player:
  dd 0

bl3_damage_site:
  jmp bl3_damage_mem
  nop 0x1
bl3_damage_return:

registersymbol(bl3_damage_site)
registersymbol(bl3_super_damage)
registersymbol(bl3_damage_to_enemies)
registersymbol(bl3_damage_to_player)

[DISABLE]
bl3_damage_site:
  db 0F 28 F9 4C 8B F1

unregistersymbol(bl3_damage_to_player)
unregistersymbol(bl3_damage_to_enemies)
unregistersymbol(bl3_super_damage)
unregistersymbol(bl3_damage_site)
dealloc(bl3_damage_mem)
