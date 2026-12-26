[ENABLE]
aobscanmodule(bl2_skill_no_cooldown_site,Borderlands2.exe,D9 41 6C C3 CC CC CC CC CC CC CC CC CC CC CC CC)
assert(bl2_skill_no_cooldown_site,D9 41 6C C3 CC)
alloc(bl2_skill_no_cooldown_mem,0x1000,bl2_skill_no_cooldown_site)
label(bl2_skill_no_cooldown_at_17)
label(bl2_skill_no_cooldown_return)

bl2_skill_no_cooldown_mem:
  fld dword ptr [ecx+0x6c]
  cmp dword ptr [ecx+0x78],0
  je bl2_skill_no_cooldown_at_17
  mov dword ptr [ecx+0x6c],0

bl2_skill_no_cooldown_at_17:
  ret
  db CC // int3
  jmp bl2_skill_no_cooldown_return

bl2_skill_no_cooldown_site:
  jmp bl2_skill_no_cooldown_mem
bl2_skill_no_cooldown_return:

registersymbol(bl2_skill_no_cooldown_site)

[DISABLE]
bl2_skill_no_cooldown_site:
  db D9 41 6C C3 CC

unregistersymbol(bl2_skill_no_cooldown_site)
dealloc(bl2_skill_no_cooldown_mem)
