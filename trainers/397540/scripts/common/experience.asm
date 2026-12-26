[ENABLE]
aobscanmodule(bl3_experience_site,Borderlands3.exe,66 0F 6E C3 0F 5B C0 83 EA 01 74 ?? 83 ?? 01 75 ?? F3 0F 10)
assert(bl3_experience_site,66 0F 6E C3 0F 5B C0)
alloc(bl3_experience_mem,0x1000,bl3_experience_site)
label(bl3_experience_at_1b)
label(bl3_experience_end)
label(bl3_experience_return)
label(bl3_infinite_exp)
label(bl3_exp_multiplier)

bl3_experience_mem:
  movd xmm0,ebx
  db 0F 5B C0 // cvtdq2ps xmm0, xmm0
  cmp dword ptr [bl3_infinite_exp],1
  jne bl3_experience_at_1b
  mov ebx,0x5f5e0ff
  cvtsi2ss xmm0,ebx
  jmp bl3_experience_end

bl3_experience_at_1b:
  cmp dword ptr [bl3_exp_multiplier],0
  je bl3_experience_end
  mulss xmm0,dword ptr [bl3_exp_multiplier]

bl3_experience_end:
  jmp bl3_experience_return

align 0x10
bl3_infinite_exp:
  dd 0

bl3_exp_multiplier:
  dd 0

bl3_experience_site:
  jmp bl3_experience_mem
  nop 0x2
bl3_experience_return:

registersymbol(bl3_experience_site)
registersymbol(bl3_infinite_exp)
registersymbol(bl3_exp_multiplier)

[DISABLE]
bl3_experience_site:
  db 66 0F 6E C3 0F 5B C0

unregistersymbol(bl3_exp_multiplier)
unregistersymbol(bl3_infinite_exp)
unregistersymbol(bl3_experience_site)
dealloc(bl3_experience_mem)
