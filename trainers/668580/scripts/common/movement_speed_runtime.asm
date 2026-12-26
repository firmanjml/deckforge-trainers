[ENABLE]
aobscanmodule(ah_movement_speed_hook_scan,AtomicHeart-Win64-Shipping.exe,84 C0 74 ?? F3 0F 10 ?? ?? ?? 00 00 48 83 C4 ?? ?? C3 F3 0F 10 83 ?? ?? 00 00 48 83 C4 ?? ?? C3 F3 0F 10)
aobscanregion(ah_movement_speed_hook_site,ah_movement_speed_hook_scan+0x12,ah_movement_speed_hook_scan+0x19,F3 0F 10 83 ?? ?? 00 00)
assert(ah_movement_speed_hook_site,F3 0F 10 83 ?? ?? 00 00)
alloc(ah_movement_speed_hook_mem,0x1000,ah_movement_speed_hook_site)
label(ah_movement_speed_hook_return)
label(ah_movement_speed_hook_saved)
label(ah_movement_speed_hook_code)
label(ah_speed)

ah_movement_speed_hook_mem:
  db F3 0F 10 83 // movss xmm0,[rbx+s1]
  readmem(ah_movement_speed_hook_scan+0x16,4)
  cmp dword ptr [ah_speed],0x0
  je ah_movement_speed_hook_code
  push rax
  mov rax,ah_player
  mov rax,[rax]
  cmp [rbx+0x20],rax
  pop rax
  jne ah_movement_speed_hook_code
  mulss xmm0,[ah_speed]

ah_movement_speed_hook_code:
  jmp ah_movement_speed_hook_return

align 0x10
ah_speed:
  dd 0

ah_movement_speed_hook_saved:
  readmem(ah_movement_speed_hook_site,8)

ah_movement_speed_hook_site:
  jmp ah_movement_speed_hook_mem
  nop 0x3
ah_movement_speed_hook_return:
registersymbol(ah_movement_speed_hook_site)
registersymbol(ah_movement_speed_hook_saved)
registersymbol(ah_speed)

[DISABLE]
ah_movement_speed_hook_site:
  readmem(ah_movement_speed_hook_saved,8)
unregistersymbol(ah_speed)
unregistersymbol(ah_movement_speed_hook_saved)
unregistersymbol(ah_movement_speed_hook_site)
dealloc(ah_movement_speed_hook_mem)
