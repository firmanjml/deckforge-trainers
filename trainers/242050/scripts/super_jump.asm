[ENABLE]
aobscanmodule(ac4_super_jump_site,AC4BFSP.exe,F3 0F 11 45 F8 F3 0F 10 05 ?? ?? ?? ?? 8B CF F3 0F 11)
assert(ac4_super_jump_site,F3 0F 11 45 F8)
alloc(ac4_super_jump_mem,0x1000,ac4_super_jump_site)
label(ac4_super_jump_return)

ac4_super_jump_mem:
  mov dword ptr [ebp-8],0x41c80000
  jmp ac4_super_jump_return

ac4_super_jump_site:
  jmp ac4_super_jump_mem
ac4_super_jump_return:

registersymbol(ac4_super_jump_site)

[DISABLE]
ac4_super_jump_site:
  db F3 0F 11 45 F8

unregistersymbol(ac4_super_jump_site)
dealloc(ac4_super_jump_mem)
