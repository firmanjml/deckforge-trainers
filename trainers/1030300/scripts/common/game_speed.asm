[ENABLE]
aobscanmodule(ss_game_speed_scan,UnityPlayer.dll,48 8B 05 ?? ?? ?? ?? F3 0F 10 80 AC 01 00 00 C3)
aobscanregion(ss_game_speed_site,ss_game_speed_scan+0x7,ss_game_speed_scan+0xE,F3 0F 10 80 AC 01 00 00)
assert(ss_game_speed_site,F3 0F 10 80 AC 01 00 00)
alloc(ss_game_speed_mem,0x1000,ss_game_speed_site)
label(ss_game_speed_restore)
label(ss_game_speed_code)
label(ss_game_speed_return)
label(ss_game_speed_saved)
label(ss_game_speed_applied)
label(ss_game_speed_factor)

ss_game_speed_mem:
  readmem(ss_game_speed_site,8)
  cmp dword ptr [ss_game_speed_factor],0
  jle ss_game_speed_restore
  push rcx
  movd ecx,xmm0
  test ecx,ecx
  pop rcx
  jle ss_game_speed_code
  mov dword ptr [ss_game_speed_applied],1
  movss xmm0,dword ptr [ss_game_speed_factor]
  movss dword ptr [rax+0x1AC],xmm0
  jmp ss_game_speed_code

ss_game_speed_restore:
  cmp dword ptr [ss_game_speed_applied],1
  jne ss_game_speed_code
  mov dword ptr [ss_game_speed_applied],0
  mov dword ptr [rax+0x1AC],0x3F800000 // 1.0
  movss xmm0,dword ptr [rax+0x1AC]

ss_game_speed_code:
  jmp ss_game_speed_return

ss_game_speed_saved:
  readmem(ss_game_speed_site,8)

align 0x10
ss_game_speed_applied:
  dd 0

ss_game_speed_factor:
  dd 0

ss_game_speed_site:
  jmp ss_game_speed_mem
  nop 0x3
ss_game_speed_return:

registersymbol(ss_game_speed_site)
registersymbol(ss_game_speed_saved)
registersymbol(ss_game_speed_factor)

[DISABLE]
ss_game_speed_site:
  readmem(ss_game_speed_saved,8)

unregistersymbol(ss_game_speed_factor)
unregistersymbol(ss_game_speed_saved)
unregistersymbol(ss_game_speed_site)
dealloc(ss_game_speed_mem)
