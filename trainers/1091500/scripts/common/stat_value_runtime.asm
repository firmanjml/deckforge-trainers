[ENABLE]
aobscanmodule(cp_stat_value_site,Cyberpunk2077.exe,F3 0F 10 74 C8 0C ?? 8D ?? 24 ?? E8 ?? ?? ?? ?? 0F 28)
assert(cp_stat_value_site,F3 0F 10 74 C8 0C)
alloc(cp_stat_value_mem,0x1000,cp_stat_value_site)
label(cp_stat_value_return)
label(cp_stat_value_code)
label(cp_maxweight)
label(cp_speedmul)
label(cp_cbcapacity)

cp_stat_value_mem:
  push rbx
  push rdx
  push rdi
  movss xmm6,[rax+rcx*8+0xC]
  mov rbx,cp_isplayerspeed
  mov rdx,cp_isplayerweight
  mov rdi,cp_isusedcapacity
  cmp dword ptr [rbx],0x1
  jne @f
  cmp dword ptr [cp_speedmul],0x0
  jle cp_stat_value_code
  mulss xmm6,[cp_speedmul]
  jmp cp_stat_value_code
@@:
  cmp dword ptr [rdx],0x1
  jne @f
  cmp dword ptr [cp_maxweight],0x0
  je cp_stat_value_code
  cvtsi2ss xmm6,dword ptr [cp_maxweight]
  movss [rax+rcx*8+0xC],xmm6
  jmp cp_stat_value_code
@@:
  cmp dword ptr [rdi],0x1
  jne cp_stat_value_code
  cmp dword ptr [cp_cbcapacity],0x1
  jne cp_stat_value_code
  mov dword ptr [rax+rcx*8+0xC],0x43DC0000
  movss xmm6,[rax+rcx*8+0xC]

cp_stat_value_code:
  mov dword ptr [rdi],0x0
  mov dword ptr [rbx],0x0
  mov dword ptr [rdx],0x0
  pop rdi
  pop rdx
  pop rbx
  jmp cp_stat_value_return

align 0x10
cp_maxweight:
  dd 0

cp_speedmul:
  dd 0

cp_cbcapacity:
  dd 0

cp_stat_value_site:
  jmp cp_stat_value_mem
  nop 0x1
cp_stat_value_return:
registersymbol(cp_stat_value_site)
registersymbol(cp_speedmul)
registersymbol(cp_maxweight)
registersymbol(cp_cbcapacity)

[DISABLE]
cp_stat_value_site:
  db F3 0F 10 74 C8 0C
unregistersymbol(cp_cbcapacity)
unregistersymbol(cp_maxweight)
unregistersymbol(cp_speedmul)
unregistersymbol(cp_stat_value_site)
dealloc(cp_stat_value_mem)
