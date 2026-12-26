[ENABLE]
aobscanmodule(di_experience_site,gamedll_x64_rwdi.dll,8B D7 0F B7 99 8C 00 00 00 E8)
assert(di_experience_site,8B D7 0F B7 99 8C 00 00 00)
alloc(di_experience_mem,0x1000,di_experience_site)
label(di_experience_at_20)
label(di_experience_at_35)
label(di_experience_return)
label(di_infinite_exp)
label(di_exp_multiplier)

di_experience_mem:
  cmp dword ptr [di_infinite_exp],1
  jne di_experience_at_20
  mov edx,0x5f5e0ff
  cmp dword ptr [rcx+0x80],edx
  jge di_experience_at_20
  mov edi,edx
  sub edi,dword ptr [rcx+0x80]
  jmp di_experience_at_35

di_experience_at_20:
  cmp dword ptr [di_exp_multiplier],0
  je di_experience_at_35
  cmp edi,0
  jle di_experience_at_35
  imul edi,dword ptr [di_exp_multiplier]

di_experience_at_35:
  mov edx,edi
  movzx ebx,word ptr [rcx+0x8c]
  jmp di_experience_return

align 0x10
di_infinite_exp:
  dd 0

di_exp_multiplier:
  dd 0

di_experience_site:
  jmp di_experience_mem
  nop 0x4
di_experience_return:

registersymbol(di_experience_site)
registersymbol(di_infinite_exp)
registersymbol(di_exp_multiplier)

[DISABLE]
di_experience_site:
  db 8B D7 0F B7 99 8C 00 00 00

unregistersymbol(di_exp_multiplier)
unregistersymbol(di_infinite_exp)
unregistersymbol(di_experience_site)
dealloc(di_experience_mem)
