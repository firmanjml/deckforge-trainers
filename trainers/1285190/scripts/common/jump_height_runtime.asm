[ENABLE]
aobscanmodule(bl4_jump_height_hook_scan,Borderlands4.exe,E8 ?? ?? ?? ?? F3 0F 5A ?? F2 0F 11 86 ?? ?? 00 00 ?? ?? ?? E8)
aobscanregion(bl4_jump_height_hook_site,bl4_jump_height_hook_scan+0x9,bl4_jump_height_hook_scan+0x10,F2 0F 11 86 ?? ?? 00 00)
assert(bl4_jump_height_hook_site,F2 0F 11 86 ?? ?? 00 00)
alloc(bl4_jump_height_hook_mem,0x1000,bl4_jump_height_hook_site)
label(bl4_jump_height_hook_return)
label(bl4_jump_height_hook_saved)
label(bl4_jump_height_hook_code)
label(bl4_jumpheight)

bl4_jump_height_hook_mem:
  cmp dword ptr [bl4_jumpheight],0x0
  jle bl4_jump_height_hook_code
  push rax
  mov rax,[bl4_player]
  cmp [rsi+0x20],rax
  pop rax
  jne bl4_jump_height_hook_code
  cvtsd2ss xmm0,xmm0
  mulss xmm0,[bl4_jumpheight]
  cvtss2sd xmm0,xmm0

bl4_jump_height_hook_code:
  db F2 0F 11 86 // movsd [rsi+s1],xmm0
  readmem(bl4_jump_height_hook_scan+0xD,4)
  jmp bl4_jump_height_hook_return

align 0x10
bl4_jumpheight:
  dd 0

bl4_jump_height_hook_saved:
  readmem(bl4_jump_height_hook_site,8)

bl4_jump_height_hook_site:
  jmp bl4_jump_height_hook_mem
  nop 0x3
bl4_jump_height_hook_return:
registersymbol(bl4_jump_height_hook_site)
registersymbol(bl4_jump_height_hook_saved)
registersymbol(bl4_jumpheight)

[DISABLE]
bl4_jump_height_hook_site:
  readmem(bl4_jump_height_hook_saved,8)
unregistersymbol(bl4_jumpheight)
unregistersymbol(bl4_jump_height_hook_saved)
unregistersymbol(bl4_jump_height_hook_site)
dealloc(bl4_jump_height_hook_mem)
