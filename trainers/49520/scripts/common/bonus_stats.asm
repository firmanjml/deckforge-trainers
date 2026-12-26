[ENABLE]
aobscanmodule(bl2_bonus_stats_site,Borderlands2.exe,8B 04 B8 5F 5E 5D C2 04 00 CC CC CC CC CC CC CC CC CC)
assert(bl2_bonus_stats_site,8B 04 B8 5F 5E)
alloc(bl2_bonus_stats_mem,0x1000,bl2_bonus_stats_site)
label(bl2_max_bonus_stats_skip)
label(bl2_remove_bonus_stats_skip)
label(bl2_bonus_stats_return)
label(bl2_max_bonus_stats)
label(bl2_remove_bonus_stats)

bl2_bonus_stats_mem:
  cmp dword ptr [bl2_max_bonus_stats],1
  jne bl2_max_bonus_stats_skip
  mov dword ptr [eax+edi*4],0x270f

bl2_max_bonus_stats_skip:
  cmp dword ptr [bl2_remove_bonus_stats],1
  jne bl2_remove_bonus_stats_skip
  mov dword ptr [eax+edi*4],0

bl2_remove_bonus_stats_skip:
  mov eax,dword ptr [eax+edi*4]
  pop edi
  pop esi
  jmp bl2_bonus_stats_return

align 0x10
bl2_max_bonus_stats:
  dd 0

bl2_remove_bonus_stats:
  dd 0

bl2_bonus_stats_site:
  jmp bl2_bonus_stats_mem
bl2_bonus_stats_return:

registersymbol(bl2_bonus_stats_site)
registersymbol(bl2_max_bonus_stats)
registersymbol(bl2_remove_bonus_stats)

[DISABLE]
bl2_bonus_stats_site:
  db 8B 04 B8 5F 5E

unregistersymbol(bl2_remove_bonus_stats)
unregistersymbol(bl2_max_bonus_stats)
unregistersymbol(bl2_bonus_stats_site)
dealloc(bl2_bonus_stats_mem)
