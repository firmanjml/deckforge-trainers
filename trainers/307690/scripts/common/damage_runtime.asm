[ENABLE]
aobscanmodule(sd_damage_hook_site,SDHDShip.exe,84 DB 74 05 F3 0F 59 76 68 80 ?? ?? 00 0F 84 ?? ?? 00 00)
assert(sd_damage_hook_site,84 DB 74 05 F3 0F 59 76 68)
alloc(sd_damage_hook_mem,0x1000,sd_damage_hook_site)
label(sd_damage_hook_return)
label(sd_damage_hook_code)
label(sd_dmg)
label(sd_dmgmul)
label(sd_defmul)
label(sd_damage_hook_float_9999999)
label(sd_damage_hook_float_05)

sd_damage_hook_mem:
  comiss xmm6,[sd_damage_hook_float_05]
  jbe sd_damage_hook_code
  push rax
  mov rax,[sd_hp_ptr]
  cmp rax,rsi
  pop rax
  jne @f
  cmp dword ptr [sd_defmul],0x0
  je sd_damage_hook_code
  divss xmm6,[sd_defmul]
  jmp sd_damage_hook_code
@@:
  cmp dword ptr [sd_dmgmul],0x0
  je @f
  mulss xmm6,[sd_dmgmul]
@@:
  cmp dword ptr [sd_dmg],0x1
  jne sd_damage_hook_code
  movss xmm6,[sd_damage_hook_float_9999999]

sd_damage_hook_code:
  test bl,bl
  je @f
  mulss xmm6,[rsi+0x68]
@@:
  jmp sd_damage_hook_return

align 0x10
sd_dmg:
  dd 0

sd_dmgmul:
  dd 0

sd_defmul:
  dd 0

align 0x10
sd_damage_hook_float_9999999:
  dd (float)9999999

sd_damage_hook_float_05:
  dd (float)0.5

sd_damage_hook_site:
  jmp sd_damage_hook_mem
  nop 0x4
sd_damage_hook_return:
registersymbol(sd_damage_hook_site)
registersymbol(sd_dmg)
registersymbol(sd_dmgmul)
registersymbol(sd_defmul)

[DISABLE]
sd_damage_hook_site:
  db 84 DB 74 05 F3 0F 59 76 68
unregistersymbol(sd_defmul)
unregistersymbol(sd_dmgmul)
unregistersymbol(sd_dmg)
unregistersymbol(sd_damage_hook_site)
dealloc(sd_damage_hook_mem)
