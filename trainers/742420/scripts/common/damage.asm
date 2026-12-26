[ENABLE]
aobscanmodule(sr_damage_site,SaintsRow_DX12.exe,F3 41 0F 58 F0 F3 0F 5F B3 E8 00 00 00 F3 0F 5D ?? ?? ?? 00 00 F3 0F 11)
assert(sr_damage_site,F3 41 0F 58 F0)
alloc(sr_damage_mem,0x1000,sr_damage_site)
label(sr_damage_at_3e)
label(sr_damage_at_54)
label(sr_damage_at_6b)
label(sr_damage_return)
label(sr_one_hit_kills)
label(sr_damage_multiplier)

sr_damage_mem:
  push rax
  cvtss2si eax,xmm8
  cmp eax,-5
  jge sr_damage_at_6b
  mov rax,sr_player
  cmp qword ptr [rax],rbx
  jne sr_damage_at_3e
  cmp dword ptr [sr_infinite_health],1
  jne sr_damage_at_6b
  mov eax,0x98967f
  cvtsi2ss xmm8,eax
  jmp sr_damage_at_6b

sr_damage_at_3e:
  cmp dword ptr [sr_damage_multiplier],0
  je sr_damage_at_54
  mulss xmm8,dword ptr [sr_damage_multiplier]

sr_damage_at_54:
  cmp dword ptr [sr_one_hit_kills],1
  jne sr_damage_at_6b
  mov eax,0xff676981
  cvtsi2ss xmm8,eax

sr_damage_at_6b:
  pop rax
  addss xmm6,xmm8
  jmp sr_damage_return

align 0x10
sr_one_hit_kills:
  dd 0

sr_damage_multiplier:
  dd 0

sr_damage_site:
  jmp sr_damage_mem
sr_damage_return:

registersymbol(sr_damage_site)
registersymbol(sr_one_hit_kills)
registersymbol(sr_damage_multiplier)

[DISABLE]
sr_damage_site:
  db F3 41 0F 58 F0

unregistersymbol(sr_damage_multiplier)
unregistersymbol(sr_one_hit_kills)
unregistersymbol(sr_damage_site)
dealloc(sr_damage_mem)
