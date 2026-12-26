[ENABLE]
aobscanmodule(bl3_player_level_site,Borderlands3.exe,39 83 ?? ?? 00 00 74 ?? 48 8D ?? ?? ?? 00 00 89 ?? ?? ?? 00 00 ?? ?? E8 ?? ?? ?? ?? ?? ?? ?? E8)
assert(bl3_player_level_site,39 83 ?? ?? 00 00)
alloc(bl3_player_level_mem,0x1000,bl3_player_level_site)
label(bl3_player_level_return)
label(bl3_player_level_saved)
label(bl3_player_level_value)

bl3_player_level_mem:
  push rax
  pop qword ptr [bl3_player_level_value]
  db 39 83 // cmp dword ptr [rbx], eax <s1>
  readmem(bl3_player_level_site+0x2,2)
  db 00 00
  jmp bl3_player_level_return

bl3_player_level_saved:
  readmem(bl3_player_level_site,6)

align 0x10
bl3_player_level_value:
  dq 0

bl3_player_level_site:
  jmp bl3_player_level_mem
  nop 0x1
bl3_player_level_return:

registersymbol(bl3_player_level_site)
registersymbol(bl3_player_level_saved)
registersymbol(bl3_player_level_value)

[DISABLE]
bl3_player_level_site:
  readmem(bl3_player_level_saved,6)

unregistersymbol(bl3_player_level_value)
unregistersymbol(bl3_player_level_saved)
unregistersymbol(bl3_player_level_site)
dealloc(bl3_player_level_mem)
