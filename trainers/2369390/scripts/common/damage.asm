[ENABLE]
aobscanmodule(fc6_damage_site,FC_m64d3d12.dll,48 8B D6 48 8B CF E8 ?? ?? ?? ?? 48 8B ?? 24 ?? ?? 8D ?? ?? ?? ?? ?? F3 0F 11 ?? 24 ?? ?? ?? ?? ?? ?? 3B)
assert(fc6_damage_site,48 8B D6 48 8B CF)
alloc(fc6_damage_mem,0x1000,fc6_damage_site)
label(fc6_damage_at_28)
label(fc6_damage_at_3e)
label(fc6_damage_return)
label(fc6_one_hit_kill)
label(fc6_damage_multiplier)

fc6_damage_mem:
  mov rdx,fc6_player
  cmp qword ptr [rdx],rdi
  je fc6_damage_at_3e
  cmp dword ptr [fc6_damage_multiplier],0
  je fc6_damage_at_28
  mulss xmm2,dword ptr [fc6_damage_multiplier]

fc6_damage_at_28:
  cmp dword ptr [fc6_one_hit_kill],1
  jne fc6_damage_at_3e
  mov edx,0xf423f
  cvtsi2ss xmm2,edx

fc6_damage_at_3e:
  mov rdx,rsi
  mov rcx,rdi
  jmp fc6_damage_return

align 0x10
fc6_one_hit_kill:
  dd 0

fc6_damage_multiplier:
  dd 0

fc6_damage_site:
  jmp fc6_damage_mem
  nop 0x1
fc6_damage_return:

registersymbol(fc6_damage_site)
registersymbol(fc6_one_hit_kill)
registersymbol(fc6_damage_multiplier)

[DISABLE]
fc6_damage_site:
  db 48 8B D6 48 8B CF

unregistersymbol(fc6_damage_multiplier)
unregistersymbol(fc6_one_hit_kill)
unregistersymbol(fc6_damage_site)
dealloc(fc6_damage_mem)
