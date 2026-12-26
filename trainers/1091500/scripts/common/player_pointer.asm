[ENABLE]
aobscanmodule(cp_player_pointer_site,Cyberpunk2077.exe,41 FF D1 48 8B 8B ?? ?? 00 00 66 0F 7E ?? E8)
assert(cp_player_pointer_site,41 FF D1 48 8B 8B ?? ?? 00 00)
alloc(cp_player_pointer_mem,0x1000,cp_player_pointer_site)
label(cp_player_pointer_return)
label(cp_player_pointer_saved)
label(cp_player_pointer_code)
label(cp_isplayerpointer)

cp_player_pointer_mem:
  mov dword ptr [cp_isplayerpointer],0x1
  call r9
  mov dword ptr [cp_isplayerpointer],0x0

cp_player_pointer_code:
  db 48 8B 8B // mov rcx,[rbx+s1]
  readmem(cp_player_pointer_site+0x6,4)
  jmp cp_player_pointer_return

align 0x10
cp_isplayerpointer:
  dd 0

cp_player_pointer_saved:
  readmem(cp_player_pointer_site,10)

cp_player_pointer_site:
  jmp cp_player_pointer_mem
  nop 0x5
cp_player_pointer_return:
registersymbol(cp_player_pointer_site)
registersymbol(cp_player_pointer_saved)
registersymbol(cp_isplayerpointer)

[DISABLE]
cp_player_pointer_site:
  readmem(cp_player_pointer_saved,10)
unregistersymbol(cp_isplayerpointer)
unregistersymbol(cp_player_pointer_saved)
unregistersymbol(cp_player_pointer_site)
dealloc(cp_player_pointer_mem)
