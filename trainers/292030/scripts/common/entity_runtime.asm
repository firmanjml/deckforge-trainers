[ENABLE]
aobscanmodule(w3_entity_hook_site,witcher3.exe,C5 FA 10 04 88 C5 FA 5E ?? EB ?? C5 FA 10 ?? ?? ?? ?? ?? ?? 85 ?? 74)
assert(w3_entity_hook_site,C5 FA 10 04 88)
alloc(w3_entity_hook_mem,0x1000,w3_entity_hook_site)
label(w3_entity_hook_return)
label(w3_entity_hook_is_horse)
label(w3_entity_hook_is_enemies)
label(w3_entity_hook_code)
label(w3_horse_stamina)
label(w3_horse_fear_lv)
label(w3_estamina)
label(w3_eattack)

w3_entity_hook_mem:
  push rbx
  mov rbx,w3_player
  cmp [rbx],rax
  je w3_entity_hook_code
  cmp dword ptr [rax+0x20],0x5
  je w3_entity_hook_is_enemies
  cmp dword ptr [rax+0x20],0x7
  je w3_entity_hook_is_horse
  cmp dword ptr [rax],0x42F00001
  je w3_entity_hook_is_horse
  cmp dword ptr [rax+0x10],0x42F00000
  jge w3_entity_hook_is_horse
  cmp dword ptr [rax+0x2C],0x8
  jne w3_entity_hook_is_enemies

w3_entity_hook_is_horse:
  cmp dword ptr [w3_horse_stamina],0x1
  jne @f
  movss xmm0,[rax+0x10]
  movss [rax+0xC],xmm0
@@:
  cmp dword ptr [w3_horse_fear_lv],0x1
  jne @f
  mov dword ptr [rax+0x18],0x4B18967F
  jmp w3_entity_hook_code
@@:
  movss xmm0,[rax+0x1C]
  comiss xmm0,[rax+0x18]
  jae @f
  movss [rax+0x18],xmm0
@@:
  jmp w3_entity_hook_code

w3_entity_hook_is_enemies:
  cmp dword ptr [w3_estamina],0x1
  jne @f
  mov dword ptr [rax+0xC],0x0
@@:
  cmp dword ptr [w3_eattack],0x1
  jne w3_entity_hook_code
  mov dword ptr [rax+0x18],0x0

w3_entity_hook_code:
  pop rbx
  movss xmm0,[rax+rcx*4]
  jmp w3_entity_hook_return

align 0x10
w3_horse_stamina:
  dd 0

w3_horse_fear_lv:
  dd 0

w3_estamina:
  dd 0

w3_eattack:
  dd 0

w3_entity_hook_site:
  jmp w3_entity_hook_mem
w3_entity_hook_return:
registersymbol(w3_entity_hook_site)
registersymbol(w3_horse_stamina)
registersymbol(w3_horse_fear_lv)
registersymbol(w3_estamina)
registersymbol(w3_eattack)

[DISABLE]
w3_entity_hook_site:
  db C5 FA 10 04 88
unregistersymbol(w3_eattack)
unregistersymbol(w3_estamina)
unregistersymbol(w3_horse_fear_lv)
unregistersymbol(w3_horse_stamina)
unregistersymbol(w3_entity_hook_site)
dealloc(w3_entity_hook_mem)
