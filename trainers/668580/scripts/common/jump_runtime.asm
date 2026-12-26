[ENABLE]
aobscanmodule(ah_jump_hook_site,AtomicHeart-Win64-Shipping.exe,48 8B 07 48 8B CF ?? 8D ?? 03 F3 0F 11 ?? ?? ?? 00 00 FF)
assert(ah_jump_hook_site,48 8B 07 48 8B CF)
alloc(ah_jump_hook_mem,0x1000,ah_jump_hook_site)
label(ah_jump_hook_return)
label(ah_jump_hook_code)
label(ah_jumpheight)

ah_jump_hook_mem:
  cmp dword ptr [ah_jumpheight],0x0
  je ah_jump_hook_code
  mov rax,ah_player
  mov rax,[rax]
  cmp [rdi+0x20],rax
  jne ah_jump_hook_code
  cvtss2si eax,xmm0
  cmp eax,#2000
  jge ah_jump_hook_code
  mulss xmm0,[ah_jumpheight]

ah_jump_hook_code:
  mov rax,[rdi]
  mov rcx,rdi
  jmp ah_jump_hook_return

align 0x10
ah_jumpheight:
  dd 0

ah_jump_hook_site:
  jmp ah_jump_hook_mem
  nop 0x1
ah_jump_hook_return:
registersymbol(ah_jump_hook_site)
registersymbol(ah_jumpheight)

[DISABLE]
ah_jump_hook_site:
  db 48 8B 07 48 8B CF
unregistersymbol(ah_jumpheight)
unregistersymbol(ah_jump_hook_site)
dealloc(ah_jump_hook_mem)
