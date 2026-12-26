[ENABLE]
aobscanmodule(bl4_gravity_hook_site,Borderlands4.exe,F3 0F 59 B6 ?? ?? 00 00 ?? 8B ?? ?? ?? 00 00 ?? 85 ?? 74 ?? ?? 81 ?? ?? ?? 00 00 EB)
assert(bl4_gravity_hook_site,F3 0F 59 B6 ?? ?? 00 00)
alloc(bl4_gravity_hook_mem,0x1000,bl4_gravity_hook_site)
label(bl4_gravity_hook_return)
label(bl4_gravity_hook_saved)
label(bl4_gravity_hook_code)
label(bl4_gravity)

bl4_gravity_hook_mem:
  db F3 0F 59 B6 // mulss xmm6,[rsi+s1]
  readmem(bl4_gravity_hook_site+0x4,4)
  cmp dword ptr [bl4_gravity],0x0
  jle bl4_gravity_hook_code
  mulss xmm6,[bl4_gravity]

bl4_gravity_hook_code:
  jmp bl4_gravity_hook_return

align 0x10
bl4_gravity:
  dd 0

bl4_gravity_hook_saved:
  readmem(bl4_gravity_hook_site,8)

bl4_gravity_hook_site:
  jmp bl4_gravity_hook_mem
  nop 0x3
bl4_gravity_hook_return:
registersymbol(bl4_gravity_hook_site)
registersymbol(bl4_gravity_hook_saved)
registersymbol(bl4_gravity)

[DISABLE]
bl4_gravity_hook_site:
  readmem(bl4_gravity_hook_saved,8)
unregistersymbol(bl4_gravity)
unregistersymbol(bl4_gravity_hook_saved)
unregistersymbol(bl4_gravity_hook_site)
dealloc(bl4_gravity_hook_mem)
