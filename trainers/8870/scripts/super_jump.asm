[ENABLE]
aobscanmodule(bsi_super_jump_site,BioShockInfinite.exe,F3 0F 10 8E 70 02 00 00 89 ?? 24)
assert(bsi_super_jump_site,F3 0F 10 8E 70 02 00 00)
alloc(bsi_super_jump_mem,0x1000,bsi_super_jump_site)
label(bsi_super_jump_return)

bsi_super_jump_mem:
  push 0x452f0000
  movss xmm1,dword ptr [esp]
  add esp,4
  jmp bsi_super_jump_return

bsi_super_jump_site:
  jmp bsi_super_jump_mem
  nop 0x3
bsi_super_jump_return:

registersymbol(bsi_super_jump_site)

[DISABLE]
bsi_super_jump_site:
  db F3 0F 10 8E 70 02 00 00

unregistersymbol(bsi_super_jump_site)
dealloc(bsi_super_jump_mem)
