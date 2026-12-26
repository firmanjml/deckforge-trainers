[ENABLE]
aobscanmodule(cp_health_site,Cyberpunk2077.exe,8A 87 AE 01 00 00 88 ?? ?? ?? 00 00 8A ?? ?? ?? 00 00 88 ?? ?? ?? 00 00 ?? 8B ?? ?? 8B ?? 24 ?? 48 83 C4)
assert(cp_health_site,8A 87 AE 01 00 00)
alloc(cp_health_mem,0x1000,cp_health_site)
label(cp_health_return)
label(cp_health_code)
label(cp_health)
label(cp_refill_health)
label(cp_playerpointer)

cp_health_mem:
  mov rax,cp_isplayerpointer
  cmp dword ptr [rax],0x1
  jne cp_health_code
  mov dword ptr [rax],0x0
  mov [cp_playerpointer],rdi
@@:
  lea rax,[rdi+0x1AE]
  cmp dword ptr [cp_refill_health],0x1
  jne @f
  mov dword ptr [cp_refill_health],0x0
  mov dword ptr [rax-0xE],0x42C7FAE1
@@:
  cmp dword ptr [cp_health],0x1
  jne cp_health_code
  cmp dword ptr [rax-0xE],0x42C7FAE1
  jge cp_health_code
  mov dword ptr [rax-0xE],0x42C7FAE1

cp_health_code:
  mov al,[rdi+0x1AE]
  jmp cp_health_return

align 0x10
cp_health:
  dd 0

cp_refill_health:
  dd 0

align 0x10
cp_playerpointer:
  dq 0

cp_health_site:
  jmp cp_health_mem
  nop 0x1
cp_health_return:
registersymbol(cp_health_site)
registersymbol(cp_health)
registersymbol(cp_refill_health)
registersymbol(cp_playerpointer)

[DISABLE]
cp_health_site:
  db 8A 87 AE 01 00 00
unregistersymbol(cp_playerpointer)
unregistersymbol(cp_refill_health)
unregistersymbol(cp_health)
unregistersymbol(cp_health_site)
dealloc(cp_health_mem)
