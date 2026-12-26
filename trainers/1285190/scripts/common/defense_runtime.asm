[ENABLE]
aobscanmodule(bl4_defense_hook_site,Borderlands4.exe,48 8B 89 ?? ?? 00 00 48 85 C9 0F 84 ?? ?? 00 00 ?? ?? ?? 0F 28 F1 E8 ?? ?? ?? ?? 48 85 C0)
assert(bl4_defense_hook_site,48 8B 89 ?? ?? 00 00)
alloc(bl4_defense_hook_mem,0x1000,bl4_defense_hook_site)
label(bl4_defense_hook_return)
label(bl4_defense_hook_saved)
label(bl4_defense_hook_code)
label(bl4_defense_hook_skip_code)
label(bl4_godmode)
label(bl4_defmul)

bl4_defense_hook_mem:
  db 48 8B 89 // mov rcx,[rcx+s1]
  readmem(bl4_defense_hook_site+0x3,4)
  test rcx,rcx
  je bl4_defense_hook_skip_code
  push rax
  mov rax,[bl4_player]
  cmp rax,rcx
  jne bl4_defense_hook_code
  cmp dword ptr [bl4_defmul],0x0
  jle @f
  divss xmm1,[bl4_defmul]
@@:
  cmp dword ptr [bl4_godmode],0x1
  jne bl4_defense_hook_code
  xor rcx,rcx

bl4_defense_hook_code:
  pop rax

bl4_defense_hook_skip_code:
  jmp bl4_defense_hook_return

align 0x10
bl4_godmode:
  dd 0

bl4_defmul:
  dd 0

bl4_defense_hook_saved:
  readmem(bl4_defense_hook_site,7)

bl4_defense_hook_site:
  jmp bl4_defense_hook_mem
  nop 0x2
bl4_defense_hook_return:
registersymbol(bl4_defense_hook_site)
registersymbol(bl4_defense_hook_saved)
registersymbol(bl4_godmode)
registersymbol(bl4_defmul)

[DISABLE]
bl4_defense_hook_site:
  readmem(bl4_defense_hook_saved,7)
unregistersymbol(bl4_defmul)
unregistersymbol(bl4_godmode)
unregistersymbol(bl4_defense_hook_saved)
unregistersymbol(bl4_defense_hook_site)
dealloc(bl4_defense_hook_mem)
