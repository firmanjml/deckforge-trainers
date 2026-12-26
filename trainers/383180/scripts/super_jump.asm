[ENABLE]
aobscanmodule(dir_super_jump_site,engine_x64_rwdi.dll,F3 0F 11 B7 D8 00 00 00 F3 44 0F 11 87 DC 00 00 00 F3 44 0F 11 8F E0 00 00 00)
assert(dir_super_jump_site,F3 0F 11 B7 D8 00 00 00)
alloc(dir_super_jump_mem,0x1000,dir_super_jump_site)
label(dir_super_jump_return)

dir_super_jump_mem:
  push 0x40400000
  mulss xmm6,dword ptr [rsp]
  mulss xmm8,dword ptr [rsp]
  mulss xmm9,dword ptr [rsp]
  add rsp,8
  movss dword ptr [rdi+0xd8],xmm6
  jmp dir_super_jump_return

dir_super_jump_site:
  jmp dir_super_jump_mem
  nop 0x3
dir_super_jump_return:

registersymbol(dir_super_jump_site)

[DISABLE]
dir_super_jump_site:
  db F3 0F 11 B7 D8 00 00 00

unregistersymbol(dir_super_jump_site)
dealloc(dir_super_jump_mem)
