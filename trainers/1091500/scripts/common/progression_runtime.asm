[ENABLE]
aobscanmodule(cp_progression_site,Cyberpunk2077.exe,03 13 89 13 48 85 F6 75 ?? ?? 8B ?? 24 ?? 48 83 C4)
assert(cp_progression_site,03 13 89 13 48 85 F6)
alloc(cp_progression_mem,0x1000,cp_progression_site)
label(cp_progression_return)
label(cp_progression_isxp)
label(cp_progression_isstreetxp)
label(cp_progression_setmax)
label(cp_progression_setmultiplier)
label(cp_progression_code)
label(cp_xp)
label(cp_xpmul)
label(cp_streetxp)
label(cp_streetxpmul)
label(cp_skillprogression)
label(cp_skillprogressionmul)

cp_progression_mem:
  push rax
  push rcx
  mov rax,cp_statsbase
  mov rax,[rax]
  cmp rbx,rax
  jb cp_progression_code
  lea rcx,[rax+0x4D0]
  cmp rbx,rcx
  ja cp_progression_code
  mov eax,[rbx-0x10]
  cmp eax,#14
  je cp_progression_isxp
  cmp eax,#17
  je cp_progression_isstreetxp
  cmp eax,#5
  je @f
  cmp eax,#12
  je @f
  cmp eax,#15
  je @f
  cmp eax,#18
  je @f
  cmp eax,#19
  je @f
  jmp cp_progression_code
@@:
  cmp dword ptr [cp_skillprogression],0x1
  je cp_progression_setmax
  cmp dword ptr [cp_skillprogressionmul],0x0
  je cp_progression_code
  lea rax,[cp_skillprogressionmul]
  jmp cp_progression_setmultiplier

cp_progression_isxp:
  cmp dword ptr [cp_xp],0x1
  je cp_progression_setmax
  cmp dword ptr [cp_xpmul],0x0
  je cp_progression_code
  lea rax,[cp_xpmul]
  jmp cp_progression_setmultiplier

cp_progression_isstreetxp:
  cmp dword ptr [cp_streetxp],0x1
  je cp_progression_setmax
  cmp dword ptr [cp_streetxpmul],0x0
  je cp_progression_code
  lea rax,[cp_streetxpmul]
  jmp cp_progression_setmultiplier

cp_progression_setmax:
  cmp dword ptr [rbx],#99999999
  jge cp_progression_code
  mov dword ptr [rbx],#99999999
  jmp cp_progression_code

cp_progression_setmultiplier:
  cmp edx,0x0
  jle cp_progression_code
  cmp dword ptr [rbx+0x4],0x0
  jle cp_progression_code
  push rdx
  fild dword ptr [rsp]
  fmul dword ptr [rax]
  fistp dword ptr [rsp]
  pop rdx
  cmp edx,[rbx+0x4]
  jle cp_progression_code
  mov edx,[rbx+0x4]
  inc edx

cp_progression_code:
  pop rcx
  pop rax
  add edx,[rbx]
  mov [rbx],edx
  test rsi,rsi
  jmp cp_progression_return

align 0x10
cp_xp:
  dd 0

cp_xpmul:
  dd 0

cp_streetxp:
  dd 0

cp_streetxpmul:
  dd 0

cp_skillprogression:
  dd 0

cp_skillprogressionmul:
  dd 0

cp_progression_site:
  jmp cp_progression_mem
  nop 0x2
cp_progression_return:
registersymbol(cp_progression_site)
registersymbol(cp_xp)
registersymbol(cp_xpmul)
registersymbol(cp_streetxp)
registersymbol(cp_streetxpmul)
registersymbol(cp_skillprogression)
registersymbol(cp_skillprogressionmul)

[DISABLE]
cp_progression_site:
  db 03 13 89 13 48 85 F6
unregistersymbol(cp_skillprogressionmul)
unregistersymbol(cp_skillprogression)
unregistersymbol(cp_streetxpmul)
unregistersymbol(cp_streetxp)
unregistersymbol(cp_xpmul)
unregistersymbol(cp_xp)
unregistersymbol(cp_progression_site)
dealloc(cp_progression_mem)
