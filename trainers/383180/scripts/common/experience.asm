[ENABLE]
aobscanmodule(dir_experience_site,gamedll_x64_rwdi.dll,8B D7 0F B7 99 8C 00 00 00 E8)
assert(dir_experience_site,8B D7 0F B7 99 8C 00 00 00)
alloc(dir_experience_mem,0x1000,dir_experience_site)
label(dir_experience_at_20)
label(dir_experience_at_35)
label(dir_experience_return)
label(dir_infinite_exp)
label(dir_exp_multiplier)

dir_experience_mem:
  cmp dword ptr [dir_infinite_exp],1
  jne dir_experience_at_20
  mov edx,0x5f5e0ff
  cmp dword ptr [rcx+0x80],edx
  jge dir_experience_at_20
  mov edi,edx
  sub edi,dword ptr [rcx+0x80]
  jmp dir_experience_at_35

dir_experience_at_20:
  cmp dword ptr [dir_exp_multiplier],0
  je dir_experience_at_35
  cmp edi,0
  jle dir_experience_at_35
  imul edi,dword ptr [dir_exp_multiplier]

dir_experience_at_35:
  mov edx,edi
  movzx ebx,word ptr [rcx+0x8c]
  jmp dir_experience_return

align 0x10
dir_infinite_exp:
  dd 0

dir_exp_multiplier:
  dd 0

dir_experience_site:
  jmp dir_experience_mem
  nop 0x4
dir_experience_return:

registersymbol(dir_experience_site)
registersymbol(dir_infinite_exp)
registersymbol(dir_exp_multiplier)

[DISABLE]
dir_experience_site:
  db 8B D7 0F B7 99 8C 00 00 00

unregistersymbol(dir_exp_multiplier)
unregistersymbol(dir_infinite_exp)
unregistersymbol(dir_experience_site)
dealloc(dir_experience_mem)
