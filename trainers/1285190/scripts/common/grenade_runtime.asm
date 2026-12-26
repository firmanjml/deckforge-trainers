[ENABLE]
aobscanmodule(bl4_grenade_hook_site,Borderlands4.exe,0F 57 C0 0F 2E F8 76 ?? ?? ?? ?? ?? ?? 00 00 ?? ?? ?? E8 ?? ?? ?? ?? 84 C0 74)
assert(bl4_grenade_hook_site,0F 57 C0 0F 2E F8)
alloc(bl4_grenade_hook_mem,0x1000,bl4_grenade_hook_site)
label(bl4_grenade_hook_return)
label(bl4_grenade_hook_code)
label(bl4_grenade_cooldown)
label(bl4_grenade_hook_min_value)

bl4_grenade_hook_mem:
  cmp dword ptr [bl4_grenade_cooldown],0x1
  jne bl4_grenade_hook_code
  movss xmm7,[bl4_grenade_hook_min_value]

bl4_grenade_hook_code:
  xorps xmm0,xmm0
  ucomiss xmm7,xmm0
  jmp bl4_grenade_hook_return

align 0x10
bl4_grenade_cooldown:
  dd 0

align 0x10
bl4_grenade_hook_min_value:
  dd (float)0.1

bl4_grenade_hook_site:
  jmp bl4_grenade_hook_mem
  nop 0x1
bl4_grenade_hook_return:
registersymbol(bl4_grenade_hook_site)
registersymbol(bl4_grenade_cooldown)

[DISABLE]
bl4_grenade_hook_site:
  db 0F 57 C0 0F 2E F8
unregistersymbol(bl4_grenade_cooldown)
unregistersymbol(bl4_grenade_hook_site)
dealloc(bl4_grenade_hook_mem)
