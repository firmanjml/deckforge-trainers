[ENABLE]
aobscanmodule(bl3_player_site,Borderlands3.exe,48 8B 9B ?? FF FF 48 85 DB 74 ?? 8B 06 39 05 ?? ?? ?? ?? 0F 8F)
assert(bl3_player_site,48 8B 9B ?? FF FF)
alloc(bl3_player_mem,0x1000,bl3_player_site)
label(bl3_player_return)
label(bl3_player_saved)
label(bl3_player_3ff)
label(bl3_player)

bl3_player_mem:
  db 48 8B 9B // mov rbx, qword ptr [rbx + 0x48ffff00] <s1>
  readmem(bl3_player_site+0x3,1)
  db FF FF 48
  mov dword ptr [bl3_player_3ff],ebx
  jmp bl3_player_return

bl3_player_saved:
  readmem(bl3_player_site,6)

align 0x10
bl3_player_3ff:
  dd 0

bl3_player:
  dq 0

bl3_player_site:
  jmp bl3_player_mem
  nop 0x1
bl3_player_return:

registersymbol(bl3_player_site)
registersymbol(bl3_player_saved)
registersymbol(bl3_player_3ff)
registersymbol(bl3_player)

[DISABLE]
bl3_player_site:
  readmem(bl3_player_saved,6)

unregistersymbol(bl3_player)
unregistersymbol(bl3_player_3ff)
unregistersymbol(bl3_player_saved)
unregistersymbol(bl3_player_site)
dealloc(bl3_player_mem)
