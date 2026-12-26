[ENABLE]
aobscanmodule(di2_stamina_hook_site,DeadIsland-Win64-Shipping.exe,80 B9 4C 01 00 00 00 ?? ?? ?? 0F 85 ?? ?? 00 00 ?? 8B ?? ?? ?? 00 00 ?? 85 ?? 74)
assert(di2_stamina_hook_site,80 B9 4C 01 00 00 00)
alloc(di2_stamina_hook_mem,0x1000,di2_stamina_hook_site)
label(di2_stamina_hook_return)
label(di2_stamina_hook_code)
label(di2_stamina)

di2_stamina_hook_mem:
  cmp dword ptr [di2_stamina],0x1
  jne di2_stamina_hook_code
  push rax
  mov rax,di2_player
  mov rax,[rax]
  cmp [rcx+0x20],rax
  pop rax
  jne di2_stamina_hook_code
  mov dword ptr [rcx+0x114],0x461C3C00

di2_stamina_hook_code:
  cmp byte ptr [rcx+0x14C],0x0
  jmp di2_stamina_hook_return

align 0x10
di2_stamina:
  dd 0

di2_stamina_hook_site:
  jmp di2_stamina_hook_mem
  nop 0x2
di2_stamina_hook_return:
registersymbol(di2_stamina_hook_site)
registersymbol(di2_stamina)

[DISABLE]
di2_stamina_hook_site:
  db 80 B9 4C 01 00 00 00
unregistersymbol(di2_stamina)
unregistersymbol(di2_stamina_hook_site)
dealloc(di2_stamina_hook_mem)
