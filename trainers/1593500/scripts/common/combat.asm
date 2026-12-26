[ENABLE]
aobscanmodule(gow_player_site,GoW.exe,F3 0F 10 B7 ?? ?? 00 00 ?? ?? ?? 75 ?? F3 0F 59 ?? ?? ?? ?? ?? ?? ?? ?? ?? F3 0F 5E F0)
assert(gow_player_site,F3 0F 10 B7 ?? ?? 00 00)
alloc(gow_player_mem,0x1000,gow_player_site)
label(gow_player_code)
label(gow_player_return)
label(gow_player_saved)
label(gow_player_health)
label(gow_infinite_health)
label(gow_god_mode)
label(gow_one_hit_kills)
label(gow_damage_multiplier)
label(gow_defense_multiplier)
aobscanmodule(gow_melee_guard_site,GoW.exe,48 85 C0 74 0D F6 80 ?? ?? 00 00 01 0F 85 ?? ?? 00 00 ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? 48 8B 7A 20)
assert(gow_melee_guard_site,48 85 C0 74 0D F6 80 ?? ?? 00 00 01)
alloc(gow_melee_guard_mem,0x1000,gow_melee_guard_site)
label(gow_melee_guard_code)
label(gow_melee_guard_end)
label(gow_melee_guard_return)
label(gow_melee_guard_saved)
aobscanmodule(gow_ranged_guard_site,GoW.exe,48 83 7F 58 00 74 ?? 80 ?? ?? 00 75 ?? 80 ?? ?? 00 74)
assert(gow_ranged_guard_site,48 83 7F 58 00)
alloc(gow_ranged_guard_mem,0x1000,gow_ranged_guard_site)
label(gow_ranged_guard_skip)
label(gow_ranged_guard_code)
label(gow_ranged_guard_return)
label(gow_ranged_guard_saved)
aobscanmodule(gow_companion_layout,GoW.exe,F3 0F 10 ?? ?? ?? 00 00 F3 0F 2C ?? 81 ?? 00 00 00 ?? 74)
aobscanmodule(gow_companion_site,GoW.exe,48 8B 10 F6 82 ?? ?? 00 00 01 75 ?? 48 8B)
assert(gow_companion_site,48 8B 10 F6 82 ?? ?? 00 00 01)
alloc(gow_companion_mem,0x1000,gow_companion_site)
label(gow_companion_code)
label(gow_companion_return)
label(gow_companion_saved)
label(gow_companion_health)
aobscanmodule(gow_damage_site,GoW.exe,F3 41 0F 11 36 48 8B 8F ?? ?? 00 00 48 85 ?? 74)
assert(gow_damage_site,F3 41 0F 11 36)
alloc(gow_damage_mem,0x1000,gow_damage_site)
label(gow_damage_enemy)
label(gow_damage_one_hit)
label(gow_damage_code)
label(gow_damage_return)
label(gow_damage_saved)
label(gow_lethal_damage)

gow_player_mem:
  mov [gow_player_health],rdi
  cmp dword ptr [gow_infinite_health],1
  jne gow_player_code
  db F3 0F 11 87 // movss dword ptr [rdi+health offset],xmm0
  readmem(gow_player_site+0x4,4)

gow_player_code:
  readmem(gow_player_site,8)
  jmp gow_player_return

gow_player_saved:
  readmem(gow_player_site,8)

align 0x10
gow_player_health:
  dq 0

gow_infinite_health:
  dd 0

gow_god_mode:
  dd 0

gow_one_hit_kills:
  dd 0

gow_damage_multiplier:
  dd 0

gow_defense_multiplier:
  dd 0


gow_melee_guard_mem:
  cmp dword ptr [gow_god_mode],1
  jne gow_melee_guard_code
  test rdx,rdx
  je gow_melee_guard_code
  push rbx
  mov rbx,[gow_player_health]
  cmp [rdx+0x20],rbx
  pop rbx
  jne gow_melee_guard_code
  test rsp,rsp
  jmp gow_melee_guard_end

gow_melee_guard_code:
  test rax,rax
  je gow_melee_guard_end
  db F6 80 // test byte ptr [rax+flag offset],1
  readmem(gow_melee_guard_site+0x7,5)

gow_melee_guard_end:
  jmp gow_melee_guard_return

gow_melee_guard_saved:
  readmem(gow_melee_guard_site,12)


gow_ranged_guard_mem:
  cmp dword ptr [gow_god_mode],1
  jne gow_ranged_guard_code
  push rax
  mov rax,[gow_player_health]
  cmp [rdi+0x58],rax
  jne gow_ranged_guard_skip
  mov qword ptr [rdi+0x58],0

gow_ranged_guard_skip:
  pop rax

gow_ranged_guard_code:
  readmem(gow_ranged_guard_site,5)
  jmp gow_ranged_guard_return

gow_ranged_guard_saved:
  readmem(gow_ranged_guard_site,5)


gow_companion_mem:
  mov rdx,[rax]
  mov [gow_companion_health],rdx
  db 83 BA // cmp dword ptr [rdx+health offset],0
  readmem(gow_companion_layout+0x4,4)
  db 00
  jg gow_companion_code
  db C7 82 // mov dword ptr [rdx+health offset],999999.0
  readmem(gow_companion_layout+0x4,4)
  db F0 23 74 49

gow_companion_code:
  readmem(gow_companion_site,10)
  jmp gow_companion_return

gow_companion_saved:
  readmem(gow_companion_site,10)

align 0x10
gow_companion_health:
  dq 0


gow_damage_mem:
  push rax
  push rbx
  db 48 8B 9F // mov rbx,[rdi+target offset]
  readmem(gow_damage_site+0x8,4)
  mov rax,[gow_player_health]
  test rax,rax
  je gow_damage_code
  cmp rax,rbx
  jne gow_damage_enemy
  cmp dword ptr [gow_defense_multiplier],0
  je gow_damage_code
  divss xmm6,dword ptr [gow_defense_multiplier]
  jmp gow_damage_code

gow_damage_enemy:
  movd eax,xmm6
  test eax,eax
  jle gow_damage_code
  mov rax,[gow_companion_health]
  test rax,rax
  je gow_damage_code
  cmp rax,rbx
  je gow_damage_code
  cmp dword ptr [gow_damage_multiplier],0
  je gow_damage_one_hit
  mulss xmm6,dword ptr [gow_damage_multiplier]

gow_damage_one_hit:
  cmp dword ptr [gow_one_hit_kills],1
  jne gow_damage_code
  movss xmm6,dword ptr [gow_lethal_damage]

gow_damage_code:
  pop rbx
  pop rax
  readmem(gow_damage_site,5)
  jmp gow_damage_return

gow_damage_saved:
  readmem(gow_damage_site,5)

align 0x10
gow_lethal_damage:
  dd 0x47C35000

gow_player_site:
  jmp gow_player_mem
  nop 0x3
gow_player_return:

gow_melee_guard_site:
  jmp gow_melee_guard_mem
  nop 0x7
gow_melee_guard_return:

gow_ranged_guard_site:
  jmp gow_ranged_guard_mem
gow_ranged_guard_return:

gow_companion_site:
  jmp gow_companion_mem
  nop 0x5
gow_companion_return:

gow_damage_site:
  jmp gow_damage_mem
gow_damage_return:

registersymbol(gow_player_site)
registersymbol(gow_player_saved)
registersymbol(gow_player_health)
registersymbol(gow_infinite_health)
registersymbol(gow_god_mode)
registersymbol(gow_one_hit_kills)
registersymbol(gow_damage_multiplier)
registersymbol(gow_defense_multiplier)
registersymbol(gow_melee_guard_site)
registersymbol(gow_melee_guard_saved)
registersymbol(gow_ranged_guard_site)
registersymbol(gow_ranged_guard_saved)
registersymbol(gow_companion_site)
registersymbol(gow_companion_saved)
registersymbol(gow_companion_health)
registersymbol(gow_damage_site)
registersymbol(gow_damage_saved)

[DISABLE]
gow_player_site:
  readmem(gow_player_saved,8)

gow_melee_guard_site:
  readmem(gow_melee_guard_saved,12)

gow_ranged_guard_site:
  readmem(gow_ranged_guard_saved,5)

gow_companion_site:
  readmem(gow_companion_saved,10)

gow_damage_site:
  readmem(gow_damage_saved,5)

unregistersymbol(gow_defense_multiplier)
unregistersymbol(gow_damage_multiplier)
unregistersymbol(gow_one_hit_kills)
unregistersymbol(gow_god_mode)
unregistersymbol(gow_infinite_health)
unregistersymbol(gow_player_health)
unregistersymbol(gow_player_saved)
unregistersymbol(gow_player_site)
unregistersymbol(gow_melee_guard_saved)
unregistersymbol(gow_melee_guard_site)
unregistersymbol(gow_ranged_guard_saved)
unregistersymbol(gow_ranged_guard_site)
unregistersymbol(gow_companion_health)
unregistersymbol(gow_companion_saved)
unregistersymbol(gow_companion_site)
unregistersymbol(gow_damage_saved)
unregistersymbol(gow_damage_site)
dealloc(gow_player_mem)
dealloc(gow_melee_guard_mem)
dealloc(gow_ranged_guard_mem)
dealloc(gow_companion_mem)
dealloc(gow_damage_mem)
