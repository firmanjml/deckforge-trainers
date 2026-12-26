[ENABLE]
aobscanmodule(fc6_jump_runtime_site,FC_m64d3d12.dll,48 8B 4B 10 0F 28 F8 E8 ?? ?? ?? ?? 48 8B ?? 10 F3 0F 59)
assert(fc6_jump_runtime_site,48 8B 4B 10 0F 28 F8)
alloc(fc6_jump_runtime_mem,0x1000,fc6_jump_runtime_site)
label(fc6_jump_runtime_at_15)
label(fc6_jump_runtime_return)
label(fc6_jump_height)

fc6_jump_runtime_mem:
  cmp dword ptr [fc6_jump_height],0
  je fc6_jump_runtime_at_15
  mulss xmm0,dword ptr [fc6_jump_height]

fc6_jump_runtime_at_15:
  mov rcx,qword ptr [rbx+0x10]
  movaps xmm7,xmm0
  jmp fc6_jump_runtime_return

align 0x10
fc6_jump_height:
  dd 0

fc6_jump_runtime_site:
  jmp fc6_jump_runtime_mem
  nop 0x2
fc6_jump_runtime_return:

registersymbol(fc6_jump_runtime_site)
registersymbol(fc6_jump_height)

[DISABLE]
fc6_jump_runtime_site:
  db 48 8B 4B 10 0F 28 F8

unregistersymbol(fc6_jump_height)
unregistersymbol(fc6_jump_runtime_site)
dealloc(fc6_jump_runtime_mem)
