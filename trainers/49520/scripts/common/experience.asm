[ENABLE]
aobscanmodule(bl2_experience_site,Borderlands2.exe,8B B0 58 0B 00 00 ?? ?? 75 25 F3 0F 7E 80 ?? 0B 00 00)
assert(bl2_experience_site,8B B0 58 0B 00 00)
alloc(bl2_experience_mem,0x1000,bl2_experience_site)
label(bl2_increase_exp_skip)
label(bl2_infinite_exp_skip)
label(bl2_experience_return)
label(bl2_increase_exp)
label(bl2_infinite_exp)

bl2_experience_mem:
  mov esi,dword ptr [eax+0xb58]
  cmp dword ptr [bl2_increase_exp],1
  jne bl2_increase_exp_skip
  fld dword ptr [esi+0x6c]
  mov dword ptr [esi+0x6c],0x447a0000
  fadd dword ptr [esi+0x6c]
  fstp dword ptr [esi+0x6c]

bl2_increase_exp_skip:
  cmp dword ptr [bl2_infinite_exp],1
  jne bl2_infinite_exp_skip
  mov dword ptr [esi+0x6c],0x4cbebc20

bl2_infinite_exp_skip:
  jmp bl2_experience_return

align 0x10
bl2_increase_exp:
  dd 0

bl2_infinite_exp:
  dd 0

bl2_experience_site:
  jmp bl2_experience_mem
  nop 0x1
bl2_experience_return:

registersymbol(bl2_experience_site)
registersymbol(bl2_increase_exp)
registersymbol(bl2_infinite_exp)

[DISABLE]
bl2_experience_site:
  db 8B B0 58 0B 00 00

unregistersymbol(bl2_infinite_exp)
unregistersymbol(bl2_increase_exp)
unregistersymbol(bl2_experience_site)
dealloc(bl2_experience_mem)
