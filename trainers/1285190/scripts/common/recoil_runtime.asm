[ENABLE]
aobscanmodule(bl4_recoil_hook_site,Borderlands4.exe,0F 28 F0 4D 85 F6 0F 84 ?? ?? 00 00 ?? 8B ?? ?? ?? 00 00 F6 ?? ?? ?? 00 00 01)
assert(bl4_recoil_hook_site,0F 28 F0 4D 85 F6)
alloc(bl4_recoil_hook_mem,0x1000,bl4_recoil_hook_site)
label(bl4_recoil_hook_return)
label(bl4_recoil_hook_code)
label(bl4_recoil)

bl4_recoil_hook_mem:
  cmp dword ptr [bl4_recoil],0x1
  jne bl4_recoil_hook_code
  xorps xmm0,xmm0

bl4_recoil_hook_code:
  movaps xmm6,xmm0
  test r14,r14
  jmp bl4_recoil_hook_return

align 0x10
bl4_recoil:
  dd 0

bl4_recoil_hook_site:
  jmp bl4_recoil_hook_mem
  nop 0x1
bl4_recoil_hook_return:
registersymbol(bl4_recoil_hook_site)
registersymbol(bl4_recoil)

[DISABLE]
bl4_recoil_hook_site:
  db 0F 28 F0 4D 85 F6
unregistersymbol(bl4_recoil)
unregistersymbol(bl4_recoil_hook_site)
dealloc(bl4_recoil_hook_mem)
