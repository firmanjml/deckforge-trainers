[ENABLE]
aobscanmodule(cp_super_jump_site,Cyberpunk2077.exe,F3 45 0F 59 C2 F3 44 0F 11 83)
assert(cp_super_jump_site,F3 45 0F 59 C2)
alloc(cp_super_jump_mem,0x1000,cp_super_jump_site)
label(cp_super_jump_return)
label(cp_super_jump_code)
label(cp_super_jump_data_500)
label(cp_super_jump_tmp_300)

cp_super_jump_mem:
  mulss xmm8,xmm10
  comiss xmm8,[cp_super_jump_data_500]
  jb @f
  cmp dword ptr [cp_super_jump_tmp_300],0x0
  jne cp_super_jump_code
  mov dword ptr [cp_super_jump_tmp_300],0x1
  addss xmm8,[cp_super_jump_data_500+0x4]
  jmp cp_super_jump_code
@@:
  mov dword ptr [cp_super_jump_tmp_300],0x0

cp_super_jump_code:
  jmp cp_super_jump_return

align 0x10
cp_super_jump_data_500:
  dd (float)4
  dd (float)10

align 0x10
cp_super_jump_tmp_300:
  dq 0 0

cp_super_jump_site:
  jmp cp_super_jump_mem
cp_super_jump_return:
registersymbol(cp_super_jump_site)

[DISABLE]
cp_super_jump_site:
  db F3 45 0F 59 C2
unregistersymbol(cp_super_jump_site)
dealloc(cp_super_jump_mem)
