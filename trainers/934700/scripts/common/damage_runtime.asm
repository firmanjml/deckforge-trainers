[ENABLE]
aobscanmodule(di2_damage_hook_site,DeadIsland-Win64-Shipping.exe,F3 41 0F 10 86 F0 00 00 00 F3 0F 59)
assert(di2_damage_hook_site,F3 41 0F 10 86 F0 00 00 00)
alloc(di2_damage_hook_mem,0x1000,di2_damage_hook_site)
label(di2_damage_hook_return)
label(di2_damage_hook_notplayer)
label(di2_damage_hook_code)
label(di2_dmg)
label(di2_dmgmul)
label(di2_defmul)

di2_damage_hook_mem:
  movss xmm0,[r14+0xF0]
  push rax
  mov rax,di2_player
  mov rax,[rax]
  cmp rax,[r14+0x20]
  jne di2_damage_hook_notplayer
  cmp dword ptr [di2_defmul],0x0
  je di2_damage_hook_code
  divss xmm0,[di2_defmul]
  jmp di2_damage_hook_code

di2_damage_hook_notplayer:
  cmp dword ptr [di2_dmgmul],0x0
  je @f
  mulss xmm0,[di2_dmgmul]
@@:
  cmp dword ptr [di2_dmg],0x1
  jne di2_damage_hook_code
  mov eax,0x461C4000
  movd xmm0,eax

di2_damage_hook_code:
  pop rax
  jmp di2_damage_hook_return

align 0x10
di2_dmg:
  dd 0

di2_dmgmul:
  dd 0

di2_defmul:
  dd 0

di2_damage_hook_site:
  jmp di2_damage_hook_mem
  nop 0x4
di2_damage_hook_return:
registersymbol(di2_damage_hook_site)
registersymbol(di2_dmg)
registersymbol(di2_dmgmul)
registersymbol(di2_defmul)

[DISABLE]
di2_damage_hook_site:
  db F3 41 0F 10 86 F0 00 00 00
unregistersymbol(di2_defmul)
unregistersymbol(di2_dmgmul)
unregistersymbol(di2_dmg)
unregistersymbol(di2_damage_hook_site)
dealloc(di2_damage_hook_mem)
