[ENABLE]
aobscanmodule(fo4_ammo_hook_site,Fallout4.exe,48 C1 E1 04 48 03 4E 58 E8)
assert(fo4_ammo_hook_site,48 C1 E1 04 48 03 4E 58)
alloc(fo4_ammo_hook_mem,0x1000,fo4_ammo_hook_site)
label(fo4_ammo_hook_return)
label(fo4_ammo_hook_code)
label(fo4_ammo_hook_skip_code)
label(fo4_ammo)

fo4_ammo_hook_mem:
  shl rcx,0x4
  add rcx,[rsi+0x58]
  cmp dword ptr [fo4_ammo],0x1
  jne fo4_ammo_hook_skip_code
  push rax
  mov rax,[fo4_ammo_ptr]
  cmp rax,[rcx]
  jne fo4_ammo_hook_code
  mov rax,[rcx+0x8]
  test rax,rax
  je fo4_ammo_hook_code
  mov dword ptr [rax+0x20],#999

fo4_ammo_hook_code:
  pop rax

fo4_ammo_hook_skip_code:
  jmp fo4_ammo_hook_return

align 0x10
fo4_ammo:
  dd 0

fo4_ammo_hook_site:
  jmp fo4_ammo_hook_mem
  nop 0x3
fo4_ammo_hook_return:
registersymbol(fo4_ammo_hook_site)
registersymbol(fo4_ammo)

[DISABLE]
fo4_ammo_hook_site:
  db 48 C1 E1 04 48 03 4E 58
unregistersymbol(fo4_ammo)
unregistersymbol(fo4_ammo_hook_site)
dealloc(fo4_ammo_hook_mem)
