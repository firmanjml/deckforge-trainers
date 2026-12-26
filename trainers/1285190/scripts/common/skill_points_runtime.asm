[ENABLE]
aobscanmodule(bl4_skill_points_hook_site,Borderlands4.exe,48 8B 8B ?? ?? 00 00 89 C0 8B 3C 81 ?? 63 ?? ?? ?? 00 00 ?? 85)
assert(bl4_skill_points_hook_site,48 8B 8B ?? ?? 00 00 89 C0)
alloc(bl4_skill_points_hook_mem,0x1000,bl4_skill_points_hook_site)
label(bl4_skill_points_hook_return)
label(bl4_skill_points_hook_saved)
label(bl4_skill_points_hook_set_value)
label(bl4_skill_points_hook_code)
label(bl4_skillpoints)
label(bl4_sdutokens)

bl4_skill_points_hook_mem:
  db 48 8B 8B // mov rcx,[rbx+s1]
  readmem(bl4_skill_points_hook_site+0x3,4)
  mov eax,eax
  cmp eax,0x0
  jne @f
  mov edi,[bl4_skillpoints]
  jmp bl4_skill_points_hook_set_value
@@:
  cmp eax,0x2
  jne @f
  mov edi,[bl4_sdutokens]
  jmp bl4_skill_points_hook_set_value
@@:
  jmp bl4_skill_points_hook_code

bl4_skill_points_hook_set_value:
  cmp edi,0x0
  jle bl4_skill_points_hook_code
  mov [rcx+rax*4],edi

bl4_skill_points_hook_code:
  jmp bl4_skill_points_hook_return

align 0x10
bl4_skillpoints:
  dd 0

bl4_sdutokens:
  dd 0

bl4_skill_points_hook_saved:
  readmem(bl4_skill_points_hook_site,9)

bl4_skill_points_hook_site:
  jmp bl4_skill_points_hook_mem
  nop 0x4
bl4_skill_points_hook_return:
registersymbol(bl4_skill_points_hook_site)
registersymbol(bl4_skill_points_hook_saved)
registersymbol(bl4_skillpoints)
registersymbol(bl4_sdutokens)

[DISABLE]
bl4_skill_points_hook_site:
  readmem(bl4_skill_points_hook_saved,9)
unregistersymbol(bl4_sdutokens)
unregistersymbol(bl4_skillpoints)
unregistersymbol(bl4_skill_points_hook_saved)
unregistersymbol(bl4_skill_points_hook_site)
dealloc(bl4_skill_points_hook_mem)
