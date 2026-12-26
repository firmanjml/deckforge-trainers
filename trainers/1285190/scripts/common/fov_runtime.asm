[ENABLE]
aobscanmodule(bl4_fov_hook_site,Borderlands4.exe,F3 0F 10 47 60 F3 0F 58 87 ?? ?? 00 00 F3 0F 11 ?? ?? ?? 00 00)
assert(bl4_fov_hook_site,F3 0F 10 47 60)
alloc(bl4_fov_hook_mem,0x1000,bl4_fov_hook_site)
label(bl4_fov_hook_return)
label(bl4_fov_hook_code)
label(bl4_fov)

bl4_fov_hook_mem:
  movss xmm0,[rdi+0x60]
  cmp dword ptr [bl4_fov],0x0
  jle bl4_fov_hook_code
  movss xmm0,[bl4_fov]

bl4_fov_hook_code:
  jmp bl4_fov_hook_return

align 0x10
bl4_fov:
  dd 0

bl4_fov_hook_site:
  jmp bl4_fov_hook_mem
bl4_fov_hook_return:
registersymbol(bl4_fov_hook_site)
registersymbol(bl4_fov)

[DISABLE]
bl4_fov_hook_site:
  db F3 0F 10 47 60
unregistersymbol(bl4_fov)
unregistersymbol(bl4_fov_hook_site)
dealloc(bl4_fov_hook_mem)
