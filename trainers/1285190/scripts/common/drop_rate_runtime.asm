[ENABLE]
aobscanmodule(bl4_drop_rate_hook_site,Borderlands4.exe,0F 57 C0 F3 0F 2A C5 F3 0F 5E ?? ?? 0F 2E ?? 76 ?? ?? 0F 2E ?? 73)
assert(bl4_drop_rate_hook_site,0F 57 C0 F3 0F 2A C5)
alloc(bl4_drop_rate_hook_mem,0x1000,bl4_drop_rate_hook_site)
label(bl4_drop_rate_hook_return)
label(bl4_drop_rate_hook_code)
label(bl4_drop_rate)

bl4_drop_rate_hook_mem:
  xorps xmm0,xmm0
  cmp dword ptr [bl4_drop_rate],0x1
  je bl4_drop_rate_hook_code
  cvtsi2ss xmm0,ebp

bl4_drop_rate_hook_code:
  jmp bl4_drop_rate_hook_return

align 0x10
bl4_drop_rate:
  dd 0

bl4_drop_rate_hook_site:
  jmp bl4_drop_rate_hook_mem
  nop 0x2
bl4_drop_rate_hook_return:
registersymbol(bl4_drop_rate_hook_site)
registersymbol(bl4_drop_rate)

[DISABLE]
bl4_drop_rate_hook_site:
  db 0F 57 C0 F3 0F 2A C5
unregistersymbol(bl4_drop_rate)
unregistersymbol(bl4_drop_rate_hook_site)
dealloc(bl4_drop_rate_hook_mem)
