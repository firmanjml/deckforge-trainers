[ENABLE]
aobscanmodule(bl3_super_jump_site,Borderlands3.exe,F3 0F 58 87 ?? ?? 00 00 F3 0F 11 ?? ?? ?? 00 00 48 8B 8F ?? ?? 00 00 48 8B 01 FF 90)
assert(bl3_super_jump_site,F3 0F 58 87 ?? ?? 00 00)
alloc(bl3_super_jump_mem,0x1000,bl3_super_jump_site)
label(bl3_super_jump_end)
label(bl3_super_jump_return)
label(bl3_super_jump_saved)

bl3_super_jump_mem:
  db 48 8D 8F // lea rcx, [rdi] <s1>
  readmem(bl3_super_jump_site+0x4,2)
  db 00 00
  addss xmm0,dword ptr [rcx]
  cmp dword ptr [rcx],0x442f0000
  jle bl3_super_jump_end
  push 0x40600000
  mulss xmm0,dword ptr [rsp]
  mov dword ptr [rsp],0x40c00000
  fld dword ptr [rsp]
  fmul dword ptr [rcx-4]
  fstp dword ptr [rcx-4]
  fld dword ptr [rsp]
  fmul dword ptr [rcx-8]
  fstp dword ptr [rcx-8]
  add rsp,8

bl3_super_jump_end:
  jmp bl3_super_jump_return

bl3_super_jump_saved:
  readmem(bl3_super_jump_site,8)

bl3_super_jump_site:
  jmp bl3_super_jump_mem
  nop 0x3
bl3_super_jump_return:

registersymbol(bl3_super_jump_site)
registersymbol(bl3_super_jump_saved)

[DISABLE]
bl3_super_jump_site:
  readmem(bl3_super_jump_saved,8)

unregistersymbol(bl3_super_jump_saved)
unregistersymbol(bl3_super_jump_site)
dealloc(bl3_super_jump_mem)
