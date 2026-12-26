[ENABLE]
aobscanmodule(sr_player_site,SaintsRow_DX12.exe,F3 0F 10 80 ?? ?? 00 00 0F 2F 05 ?? ?? ?? ?? 73 ?? 0F 2F 05 ?? ?? ?? ?? 76 ?? 0F 57 ?? EB ?? F3 0F 10)
assert(sr_player_site,F3 0F 10 80 ?? ?? 00 00)
alloc(sr_player_mem,0x1000,sr_player_site)
label(sr_player_at_2c)
label(sr_player_return)
label(sr_player_saved)
label(sr_infinite_health)
label(sr_player)

sr_player_mem:
  push rbx
  mov rbx,rax
  mov qword ptr [sr_player],rbx
  db 48 8D 98 // lea rbx, [rax] <s1>
  readmem(sr_player_site+0x4,2)
  db 00 00
  movss xmm0,dword ptr [rbx]
  cmp dword ptr [sr_infinite_health],1
  jne sr_player_at_2c
  addss xmm0,xmm0
  movss dword ptr [rbx+4],xmm0

sr_player_at_2c:
  pop rbx
  jmp sr_player_return

sr_player_saved:
  readmem(sr_player_site,8)

align 0x10
sr_infinite_health:
  dd 0

sr_player:
  dq 0

sr_player_site:
  jmp sr_player_mem
  nop 0x3
sr_player_return:

registersymbol(sr_player_site)
registersymbol(sr_player_saved)
registersymbol(sr_infinite_health)
registersymbol(sr_player)

[DISABLE]
sr_player_site:
  readmem(sr_player_saved,8)

unregistersymbol(sr_player)
unregistersymbol(sr_infinite_health)
unregistersymbol(sr_player_saved)
unregistersymbol(sr_player_site)
dealloc(sr_player_mem)
