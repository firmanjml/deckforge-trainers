[ENABLE]
aobscanmodule(dl2_damage_runtime_scan,gamedll_ph_x64_rwdi.dll,49 03 CF F3 0F 10 30 0F 28 CE E8 ?? ?? ?? ?? 48 ?? ?? E8 ?? ?? ?? ?? 48 ?? ?? 0F 28 ?? E8 ?? ?? ?? ?? F3 ?? 0F 5F ?? ?? ?? ?? F3 0F 5C)
aobscanregion(dl2_damage_runtime_site,dl2_damage_runtime_scan+0x3,dl2_damage_runtime_scan+0x9,F3 0F 10 30 0F 28 CE)
assert(dl2_damage_runtime_site,F3 0F 10 30 0F 28 CE)
alloc(dl2_damage_runtime_mem,4096,dl2_damage_runtime_site)
label(dl2_damage_runtime_defense)
label(dl2_damage_runtime_defense_flag)
label(dl2_damage_runtime_enemy)
label(dl2_damage_runtime_kill)
label(dl2_damage_runtime_done)
label(dl2_damage_runtime_one_hit)
label(dl2_damage_runtime_multiplier)
label(dl2_damage_runtime_saved)
label(dl2_damage_runtime_return)

dl2_damage_runtime_mem:
pushfq
  push rbx
  cmp dword ptr [rax],0
  jle dl2_damage_runtime_done
  mov rbx,dl2_health_runtime_pointer
  mov rbx,[rbx]
  cmp rbx,rdi
  ja dl2_damage_runtime_enemy
  lea rbx,[rbx+0x200]
  cmp rbx,rdi
  jb dl2_damage_runtime_enemy
  mov rbx,dl2_health_runtime_on
  cmp dword ptr [rbx],1
  jne dl2_damage_runtime_defense
  mov dword ptr [rax],0
  jmp dl2_damage_runtime_done
dl2_damage_runtime_defense:
  cmp dword ptr [dl2_damage_runtime_defense_flag],0
  je dl2_damage_runtime_done
  fld dword ptr [rax]
  fdiv dword ptr [dl2_damage_runtime_defense_flag]
  fstp dword ptr [rax]
  jmp dl2_damage_runtime_done
dl2_damage_runtime_enemy:
  cmp dword ptr [dl2_damage_runtime_multiplier],0
  je dl2_damage_runtime_kill
  fld dword ptr [rax]
  fmul dword ptr [dl2_damage_runtime_multiplier]
  fstp dword ptr [rax]
dl2_damage_runtime_kill:
  cmp dword ptr [dl2_damage_runtime_one_hit],1
  jne dl2_damage_runtime_done
  mov dword ptr [rax],0x497423f0
dl2_damage_runtime_done:
  pop rbx
  popfq
  readmem(dl2_damage_runtime_site,7)
  jmp dl2_damage_runtime_return

align 8
dl2_damage_runtime_one_hit:
  dd 0
dl2_damage_runtime_multiplier:
  dd 0
dl2_damage_runtime_defense_flag:
  dd 0
dl2_damage_runtime_saved:
  readmem(dl2_damage_runtime_site,7)

dl2_damage_runtime_site:
  jmp dl2_damage_runtime_mem
  nop 2
dl2_damage_runtime_return:

registersymbol(dl2_damage_runtime_site)
registersymbol(dl2_damage_runtime_saved)
registersymbol(dl2_damage_runtime_one_hit)
registersymbol(dl2_damage_runtime_multiplier)
registersymbol(dl2_damage_runtime_defense_flag)

[DISABLE]
dl2_damage_runtime_site:
  readmem(dl2_damage_runtime_saved,7)
unregistersymbol(dl2_damage_runtime_defense_flag)
unregistersymbol(dl2_damage_runtime_multiplier)
unregistersymbol(dl2_damage_runtime_one_hit)
unregistersymbol(dl2_damage_runtime_saved)
unregistersymbol(dl2_damage_runtime_site)
dealloc(dl2_damage_runtime_mem)
