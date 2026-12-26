[ENABLE]
aobscanmodule(di2_stamina_damage_hook_site,DeadIsland-Win64-Shipping.exe,F3 0F 5C CE 66 0F 5A C0 F3 0F 11 83 ?? ?? 00 00 FF 90 ?? ?? 00 00)
assert(di2_stamina_damage_hook_site,F3 0F 5C CE 66 0F 5A C0)
alloc(di2_stamina_damage_hook_mem,0x1000,di2_stamina_damage_hook_site)
label(di2_stamina_damage_hook_return)
label(di2_stamina_damage_hook_code)
label(di2_staminadmg)
label(di2_staminadmgmul)

di2_stamina_damage_hook_mem:
  push rax
  mov rax,di2_player
  mov rax,[rax]
  cmp [rbx+0x20],rax
  je di2_stamina_damage_hook_code
  cmp dword ptr [di2_staminadmgmul],0x0
  je @f
  mulss xmm6,[di2_staminadmgmul]
@@:
  cmp dword ptr [di2_staminadmg],0x1
  jne di2_stamina_damage_hook_code
  mov eax,0x4B18967F
  movd xmm6,eax

di2_stamina_damage_hook_code:
  pop rax
  subss xmm1,xmm6
  db 66 0F 5A C0 // cvtpd2ps xmm0,xmm0
  jmp di2_stamina_damage_hook_return

align 0x10
di2_staminadmg:
  dd 0

di2_staminadmgmul:
  dd 0

di2_stamina_damage_hook_site:
  jmp di2_stamina_damage_hook_mem
  nop 0x3
di2_stamina_damage_hook_return:
registersymbol(di2_stamina_damage_hook_site)
registersymbol(di2_staminadmg)
registersymbol(di2_staminadmgmul)

[DISABLE]
di2_stamina_damage_hook_site:
  db F3 0F 5C CE 66 0F 5A C0
unregistersymbol(di2_staminadmgmul)
unregistersymbol(di2_staminadmg)
unregistersymbol(di2_stamina_damage_hook_site)
dealloc(di2_stamina_damage_hook_mem)
