[ENABLE]
aobscanmodule(di_super_jump_site,engine_x64_rwdi.dll,F3 0F 11 B7 D8 00 00 00 F3 44 0F 11 87 DC 00 00 00 F3 44 0F 11 8F E0 00 00 00)
assert(di_super_jump_site,F3 0F 11 B7 D8 00 00 00)
alloc(di_super_jump_mem,0x1000,di_super_jump_site)
label(di_super_jump_return)

di_super_jump_mem:
  push 0x40400000
  mulss xmm6,dword ptr [rsp]
  mulss xmm8,dword ptr [rsp]
  mulss xmm9,dword ptr [rsp]
  add rsp,8
  movss dword ptr [rdi+0xd8],xmm6
  jmp di_super_jump_return

di_super_jump_site:
  jmp di_super_jump_mem
  nop 0x3
di_super_jump_return:

registersymbol(di_super_jump_site)

[DISABLE]
di_super_jump_site:
  db F3 0F 11 B7 D8 00 00 00

unregistersymbol(di_super_jump_site)
dealloc(di_super_jump_mem)
