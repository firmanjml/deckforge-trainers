[ENABLE]
aobscanmodule(bmw_jump_site,b1-Win64-Shipping.exe,0F 5A C0 41 8D 50 03 F2 0F 5F 83 ?? ?? 00 00 F2 0F 11 83 ?? ?? 00 00 FF 90)
assert(bmw_jump_site,0F 5A C0 41 8D 50 03)
alloc(bmw_jump_mem,0x1000,bmw_jump_site)
label(bmw_jump_code)
label(bmw_jump_return)
label(bmw_jump_saved)
label(bmw_no_jump)
label(bmw_jump_factor)

bmw_jump_mem:
  cmp dword ptr [bmw_jump_factor],0
  jle bmw_jump_code
  comiss xmm0,dword ptr [bmw_no_jump]
  jbe bmw_jump_code
  push rax
  mov rax,[bmw_player]
  cmp [rbx+0x20],rax
  pop rax
  jne bmw_jump_code
  mulss xmm0,dword ptr [bmw_jump_factor]

bmw_jump_code:
  readmem(bmw_jump_site,7)
  jmp bmw_jump_return

bmw_jump_saved:
  readmem(bmw_jump_site,7)

align 0x10
bmw_no_jump:
  dd 0

bmw_jump_factor:
  dd 0

bmw_jump_site:
  jmp bmw_jump_mem
  nop 0x2
bmw_jump_return:

registersymbol(bmw_jump_site)
registersymbol(bmw_jump_saved)
registersymbol(bmw_jump_factor)

[DISABLE]
bmw_jump_site:
  readmem(bmw_jump_saved,7)

unregistersymbol(bmw_jump_factor)
unregistersymbol(bmw_jump_saved)
unregistersymbol(bmw_jump_site)
dealloc(bmw_jump_mem)
