[ENABLE]
aobscanmodule(bl3_drop_level_site,Borderlands3.exe,B8 01 00 00 00 66 0F 6E CB 0F 5B C9)
assert(bl3_drop_level_site,B8 01 00 00 00)
alloc(bl3_drop_level_mem,0x1000,bl3_drop_level_site)
label(bl3_drop_level_at_18)
label(bl3_drop_level_return)
label(bl3_drop_level_match)

bl3_drop_level_mem:
  cmp dword ptr [bl3_drop_level_match],1
  jne bl3_drop_level_at_18
  mov eax,dword ptr [bl3_player_level_value]
  cmp eax,ebx
  jle bl3_drop_level_at_18
  mov ebx,eax

bl3_drop_level_at_18:
  mov eax,1
  jmp bl3_drop_level_return

align 0x10
bl3_drop_level_match:
  dd 0

bl3_drop_level_site:
  jmp bl3_drop_level_mem
bl3_drop_level_return:

registersymbol(bl3_drop_level_site)
registersymbol(bl3_drop_level_match)

[DISABLE]
bl3_drop_level_site:
  db B8 01 00 00 00

unregistersymbol(bl3_drop_level_match)
unregistersymbol(bl3_drop_level_site)
dealloc(bl3_drop_level_mem)
