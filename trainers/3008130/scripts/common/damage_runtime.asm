[ENABLE]
aobscanmodule(dlb_damage_runtime_context,gamedll_ph_x64_rwdi.dll,49 03 CF F3 0F 10 30 0F 28 CE E8 ?? ?? ?? ?? 48 ?? ?? E8 ?? ?? ?? ?? 48 ?? ?? 0F 28 ?? E8 ?? ?? ?? ?? F3 ?? 0F 5F ?? ?? ?? ?? F3 0F 5C)
aobscanregion(dlb_damage_runtime_site,dlb_damage_runtime_context+0x3,dlb_damage_runtime_context+0x9,F3 0F 10 30 0F 28 CE)
assert(dlb_damage_runtime_site,F3 0F 10 30 0F 28 CE)
alloc(dlb_damage_runtime_mem,4096,dlb_damage_runtime_site)
label(dlb_damage_runtime_return)
label(dlb_damage_runtime_saved)
label(dlb_damage_runtime_player)
label(dlb_damage_runtime_defense)
label(dlb_damage_runtime_enemy)
label(dlb_damage_runtime_one_hit)
label(dlb_damage_runtime_done)
label(dlb_one_hit)
label(dlb_damage_multiplier)
label(dlb_defense_multiplier)

dlb_damage_runtime_mem:
pushfq
  push rbx
  push rcx
  cmp dword ptr [rax],0
  jle dlb_damage_runtime_done
  mov rcx,rdi
  sub rcx,[dlb_health_ptr]
  cmp rcx,0x200
  jb dlb_damage_runtime_player
  mov rcx,rdi
  sub rcx,[dlb_vehicle_health_ptr]
  cmp rcx,0x200
  jae dlb_damage_runtime_enemy
dlb_damage_runtime_player:
  cmp dword ptr [dlb_health_enabled],1
  jne dlb_damage_runtime_defense
  mov dword ptr [rax],0
  jmp dlb_damage_runtime_done
dlb_damage_runtime_defense:
  cmp dword ptr [dlb_defense_multiplier],0
  jle dlb_damage_runtime_done
  fld dword ptr [rax]
  fdiv dword ptr [dlb_defense_multiplier]
  fstp dword ptr [rax]
  jmp dlb_damage_runtime_done
dlb_damage_runtime_enemy:
  cmp dword ptr [dlb_damage_multiplier],0
  je dlb_damage_runtime_one_hit
  fld dword ptr [dlb_damage_multiplier]
  fmul dword ptr [rax]
  fstp dword ptr [rax]
dlb_damage_runtime_one_hit:
  cmp dword ptr [dlb_one_hit],1
  jne dlb_damage_runtime_done
  mov dword ptr [rax],0x4EEE6B28
dlb_damage_runtime_done:
  pop rcx
  pop rbx
  popfq
  movss xmm6,[rax]
  movaps xmm1,xmm6
  jmp dlb_damage_runtime_return

dlb_damage_runtime_saved:
  readmem(dlb_damage_runtime_site,7)

align 4
dlb_one_hit:
  dd 0
dlb_damage_multiplier:
  dd (float)1.0
dlb_defense_multiplier:
  dd (float)1.0

dlb_damage_runtime_site:
  jmp dlb_damage_runtime_mem
  nop 2
dlb_damage_runtime_return:
registersymbol(dlb_damage_runtime_site)
registersymbol(dlb_damage_runtime_saved)
registersymbol(dlb_one_hit)
registersymbol(dlb_damage_multiplier)
registersymbol(dlb_defense_multiplier)

[DISABLE]
dlb_damage_runtime_site:
  readmem(dlb_damage_runtime_saved,7)
unregistersymbol(dlb_defense_multiplier)
unregistersymbol(dlb_damage_multiplier)
unregistersymbol(dlb_one_hit)
unregistersymbol(dlb_damage_runtime_saved)
unregistersymbol(dlb_damage_runtime_site)
dealloc(dlb_damage_runtime_mem)
