[ENABLE]
aobscanmodule(bl4_sway_hook_site,Borderlands4.exe,0F 57 C0 44 0F 2E D0 76 ?? ?? ?? ?? ?? ?? ?? ?? ?? 80 ?? ?? 01 75)
assert(bl4_sway_hook_site,0F 57 C0 44 0F 2E D0)
alloc(bl4_sway_hook_mem,0x1000,bl4_sway_hook_site)
label(bl4_sway_hook_return)
label(bl4_sway_hook_code)

bl4_sway_hook_mem:
  push rax
  mov eax,[bl4_recoil]
  cmp eax,0x1
  jne bl4_sway_hook_code
  xorps xmm10,xmm10

bl4_sway_hook_code:
  pop rax
  xorps xmm0,xmm0
  ucomiss xmm10,xmm0
  jmp bl4_sway_hook_return

bl4_sway_hook_site:
  jmp bl4_sway_hook_mem
  nop 0x2
bl4_sway_hook_return:
registersymbol(bl4_sway_hook_site)

[DISABLE]
bl4_sway_hook_site:
  db 0F 57 C0 44 0F 2E D0
unregistersymbol(bl4_sway_hook_site)
dealloc(bl4_sway_hook_mem)
