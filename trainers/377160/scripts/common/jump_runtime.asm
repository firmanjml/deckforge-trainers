[ENABLE]
aobscanmodule(fo4_jump_hook_site,Fallout4.exe,0F 11 BF 60 01 00 00 FF 90)
assert(fo4_jump_hook_site,0F 11 BF 60 01 00 00)
alloc(fo4_jump_hook_mem,0x1000,fo4_jump_hook_site)
label(fo4_jump_hook_return)
label(fo4_jump_hook_code)
label(fo4_jumpheight)

fo4_jump_hook_mem:
  movups [rdi+0x160],xmm7
  cmp dword ptr [fo4_jumpheight],0x0
  jle fo4_jump_hook_code
  fld dword ptr [rdi+0x168]
  fmul dword ptr [fo4_jumpheight]
  fstp dword ptr [rdi+0x168]

fo4_jump_hook_code:
  jmp fo4_jump_hook_return

align 0x10
fo4_jumpheight:
  dd 0

fo4_jump_hook_site:
  jmp fo4_jump_hook_mem
  nop 0x2
fo4_jump_hook_return:
registersymbol(fo4_jump_hook_site)
registersymbol(fo4_jumpheight)

[DISABLE]
fo4_jump_hook_site:
  db 0F 11 BF 60 01 00 00
unregistersymbol(fo4_jumpheight)
unregistersymbol(fo4_jump_hook_site)
dealloc(fo4_jump_hook_mem)
