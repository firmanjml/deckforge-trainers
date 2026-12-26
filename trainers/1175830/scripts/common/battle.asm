[ENABLE]
aobscanmodule(lom_battle_site,Legend of Mana.exe,8B 06 85 C0 44 8B 4E 04 0F 45 ?? ?? 6B ?? 64)
assert(lom_battle_site,8B 06 85 C0 44 8B 4E 04)
alloc(lom_battle_mem,0x1000,lom_battle_site)
label(lom_party_count)
label(lom_party_known)
label(lom_battle_code)
label(lom_battle_return)
label(lom_battle_saved)
label(lom_party_list)
label(lom_infinite_health)
label(lom_one_hit_kills)
aobscanmodule(lom_enemy_damage_site,Legend of Mana.exe,8B 48 04 2B CF ?? 0F 48 ?? 89 ?? 04 8B)
assert(lom_enemy_damage_site,8B 48 04 2B CF)
alloc(lom_enemy_damage_mem,0x1000,lom_enemy_damage_site)
label(lom_enemy_damage_code)
label(lom_enemy_damage_return)
label(lom_enemy_damage_saved)

lom_battle_mem:
  mov rax,lom_party_list
  cmp dword ptr [rax+0x20],0xBB8
  jb lom_party_count
  xor r9d,r9d
  mov [rax],r9
  mov [rax+8],r9
  mov [rax+0x10],r9
  mov [rax+0x18],r9
  mov [rax+0x20],r9d

lom_party_count:
  inc dword ptr [rax+0x20]
  cmp [rax],rsi
  je lom_party_known
  cmp [rax+8],rsi
  je lom_party_known
  cmp [rax+0x10],rsi
  je lom_party_known
  cmp [rax+0x18],rsi
  je lom_party_known
  mov r9,[rax+0x10]
  mov [rax+0x18],r9
  mov r9,[rax+8]
  mov [rax+0x10],r9
  mov r9,[rax]
  mov [rax+8],r9
  mov [rax],rsi

lom_party_known:
  cmp dword ptr [lom_infinite_health],1
  jne lom_battle_code
  mov eax,[rsi]
  test eax,eax
  jle lom_battle_code
  mov [rsi+4],eax

lom_battle_code:
  readmem(lom_battle_site,8)
  jmp lom_battle_return

lom_battle_saved:
  readmem(lom_battle_site,8)

align 0x10
lom_party_list:
  dq 0 0 0 0 0

lom_infinite_health:
  dd 0

lom_one_hit_kills:
  dd 0


lom_enemy_damage_mem:
  cmp dword ptr [lom_one_hit_kills],1
  jne lom_enemy_damage_code
  mov rcx,lom_party_list
  cmp [rcx],rax
  je lom_enemy_damage_code
  cmp [rcx+8],rax
  je lom_enemy_damage_code
  cmp [rcx+0x10],rax
  je lom_enemy_damage_code
  cmp [rcx+0x18],rax
  je lom_enemy_damage_code
  test edi,edi
  jle lom_enemy_damage_code
  add edi,[rax+4]

lom_enemy_damage_code:
  readmem(lom_enemy_damage_site,5)
  jmp lom_enemy_damage_return

lom_enemy_damage_saved:
  readmem(lom_enemy_damage_site,5)

lom_battle_site:
  jmp lom_battle_mem
  nop 0x3
lom_battle_return:

lom_enemy_damage_site:
  jmp lom_enemy_damage_mem
lom_enemy_damage_return:

registersymbol(lom_battle_site)
registersymbol(lom_battle_saved)
registersymbol(lom_infinite_health)
registersymbol(lom_one_hit_kills)
registersymbol(lom_enemy_damage_site)
registersymbol(lom_enemy_damage_saved)

[DISABLE]
lom_battle_site:
  readmem(lom_battle_saved,8)

lom_enemy_damage_site:
  readmem(lom_enemy_damage_saved,5)

unregistersymbol(lom_one_hit_kills)
unregistersymbol(lom_infinite_health)
unregistersymbol(lom_battle_saved)
unregistersymbol(lom_battle_site)
unregistersymbol(lom_enemy_damage_saved)
unregistersymbol(lom_enemy_damage_site)
dealloc(lom_battle_mem)
dealloc(lom_enemy_damage_mem)
