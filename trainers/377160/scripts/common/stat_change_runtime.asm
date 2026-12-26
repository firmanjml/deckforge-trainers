[ENABLE]
aobscanmodule(fo4_stat_change_hook_site,Fallout4.exe,F3 0F 11 74 9D 00 ?? ?? ?? F3 0F 5C)
assert(fo4_stat_change_hook_site,F3 0F 11 74 9D 00)
alloc(fo4_stat_change_hook_mem,0x1000,fo4_stat_change_hook_site)
label(fo4_stat_change_hook_return)
label(fo4_stat_change_hook_code)

fo4_stat_change_hook_mem:
  push rax
  push rdx
  mov eax,[fo4_hp]
  cmp eax,0x1
  jne fo4_stat_change_hook_code
  lea rdx,[rbp+rbx*4+0x0]
  mov rax,[fo4_health_pointer]
  cmp rax,rdx
  jne fo4_stat_change_hook_code
  xorps xmm6,xmm6

fo4_stat_change_hook_code:
  pop rdx
  pop rax
  movss [rbp+rbx*4+0x0],xmm6
  jmp fo4_stat_change_hook_return

fo4_stat_change_hook_site:
  jmp fo4_stat_change_hook_mem
  nop 0x1
fo4_stat_change_hook_return:
registersymbol(fo4_stat_change_hook_site)

[DISABLE]
fo4_stat_change_hook_site:
  db F3 0F 11 74 9D 00
unregistersymbol(fo4_stat_change_hook_site)
dealloc(fo4_stat_change_hook_mem)
