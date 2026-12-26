[ENABLE]
aobscanmodule(bl4_shield_hook_scan,Borderlands4.exe,48 8D ?? 24 ?? ?? 00 00 E8 ?? ?? ?? ?? F3 0F 10 ?? ?? F3 0F 10 48 30 F3 0F 5C ?? F3 0F 10 90 C8 00 00 00 F3 0F 5C ?? F3 0F 5E ?? F3 0F 10 ?? ?? ?? ?? ?? 0F 28 ?? F3 0F 5C)
aobscanregion(bl4_shield_hook_site,bl4_shield_hook_scan+0x12,bl4_shield_hook_scan+0x16,F3 0F 10 48 30)
assert(bl4_shield_hook_site,F3 0F 10 48 30)
alloc(bl4_shield_hook_mem,0x1000,bl4_shield_hook_site)
label(bl4_shield_hook_return)
label(bl4_shield_hook_code)
label(bl4_shield)
label(bl4_max_shield)
label(bl4_shield_hook_float_0)

bl4_shield_hook_mem:
  cmp dword ptr [bl4_shield],0x1
  jne @f
  movss xmm1,[rax+0x30]
  movss [rax+0xC8],xmm1
@@:
  movss xmm1,[bl4_max_shield]
  comiss xmm1,[bl4_shield_hook_float_0]
  jbe bl4_shield_hook_code
  movss [rax+0x30],xmm1

bl4_shield_hook_code:
  movss xmm1,[rax+0x30]
  jmp bl4_shield_hook_return

align 0x10
bl4_shield:
  dd 0

bl4_max_shield:
  dd 0

align 0x10
bl4_shield_hook_float_0:
  dd 0

bl4_shield_hook_site:
  jmp bl4_shield_hook_mem
bl4_shield_hook_return:
registersymbol(bl4_shield_hook_site)
registersymbol(bl4_shield)
registersymbol(bl4_max_shield)

[DISABLE]
bl4_shield_hook_site:
  db F3 0F 10 48 30
unregistersymbol(bl4_max_shield)
unregistersymbol(bl4_shield)
unregistersymbol(bl4_shield_hook_site)
dealloc(bl4_shield_hook_mem)
