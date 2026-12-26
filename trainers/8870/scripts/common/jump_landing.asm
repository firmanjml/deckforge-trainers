[ENABLE]
aobscanmodule(bsi_jump_landing_site,BioShockInfinite.exe,D9 5C 24 04 F3 0F 10 54 24 04 F3 0F 10 44 24 08)
assert(bsi_jump_landing_site,D9 5C 24 04 F3 0F 10 54 24 04)
alloc(bsi_jump_landing_mem,0x1000,bsi_jump_landing_site)
label(bsi_jump_landing_return)

bsi_jump_landing_mem:
  db DD D8 // fstp st(0)
  mov dword ptr [esp+4],0x4cbebc20
  movss xmm2,dword ptr [esp+4]
  jmp bsi_jump_landing_return

bsi_jump_landing_site:
  jmp bsi_jump_landing_mem
  nop 0x5
bsi_jump_landing_return:

registersymbol(bsi_jump_landing_site)

[DISABLE]
bsi_jump_landing_site:
  db D9 5C 24 04 F3 0F 10 54 24 04

unregistersymbol(bsi_jump_landing_site)
dealloc(bsi_jump_landing_mem)
