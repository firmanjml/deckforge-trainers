// This fixed-offset variant captures the player pawn when its getter runs.
// Other embedded build variants use different hooks and are not selected here.
// The 32 package options use recovered game scripts. Set Game Speed is omitted:
// the source delegates it to injected TrSpeedHack_x64.dll, which Forge does not load.

[ENABLE]
aobscanmodule(hl_player_site,HogwartsLegacy.exe,48 8B 81 78 02 00 00 48 85 C0 75 ?? 48 8B ?? ?? ?? 00 00 C3)
assert(hl_player_site,48 8B 81 78 02 00 00)
alloc(hl_player_mem,1024,hl_player_site)
label(hl_player_return)
label(hl_player)

hl_player_mem:
  mov rax,[rcx+0x278]
  mov [hl_player],rax
  jmp hl_player_return

align 8
hl_player:
  dq 0

hl_player_site:
  jmp hl_player_mem
  nop 2
hl_player_return:

registersymbol(hl_player_site)
registersymbol(hl_player)

[DISABLE]
hl_player_site:
  db 48 8B 81 78 02 00 00
unregistersymbol(hl_player)
unregistersymbol(hl_player_site)
dealloc(hl_player_mem)
