[ENABLE]
aobscanmodule(doom_player_site,DOOMEternalx64vk.exe,F3 0F 59 58 0C F3 0F 5C ?? F3 0F 11 ?? ?? ?? 00 00 48 8B ?? ?? ?? ?? 00 FF 90 ?? ?? 00 00)
aobscanmodule(doom_player_ref,DOOMEternalx64vk.exe,F3 0F 10 41 44 0F 57 C9 F3 0F 58 C1 F3 0F 58 81 ?? 00 00 00 C3)
assert(doom_player_site,F3 0F 59 58 0C)
alloc(doom_player_mem,0x1000,doom_player_site)
label(doom_player_at_17)
label(doom_player_at_2a)
label(doom_player_return)
label(doom_infinite_health)
label(doom_infinite_shield)
label(doom_player)

doom_player_mem:
  mov qword ptr [doom_player],rcx
  cmp dword ptr [doom_infinite_health],1
  jne doom_player_at_17
  mov dword ptr [rcx+0x44],0x4479c000

doom_player_at_17:
  cmp dword ptr [doom_infinite_shield],1
  jne doom_player_at_2a
  db C7 81 // mov dword ptr [rcx], 0x4479c000 <r1>
  readmem(doom_player_ref+0x10,2)
  db 00 00 00 C0 79 44

doom_player_at_2a:
  mulss xmm3,dword ptr [rax+0xc]
  jmp doom_player_return

align 0x10
doom_infinite_health:
  dd 0

doom_infinite_shield:
  dd 0

doom_player:
  dq 0

doom_player_site:
  jmp doom_player_mem
doom_player_return:

registersymbol(doom_player_site)
registersymbol(doom_infinite_health)
registersymbol(doom_infinite_shield)
registersymbol(doom_player)

[DISABLE]
doom_player_site:
  db F3 0F 59 58 0C

unregistersymbol(doom_player)
unregistersymbol(doom_infinite_shield)
unregistersymbol(doom_infinite_health)
unregistersymbol(doom_player_site)
dealloc(doom_player_mem)
