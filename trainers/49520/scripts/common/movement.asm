[ENABLE]
aobscanmodule(bl2_movement_scan,Borderlands2.exe,F3 0F 10 89 0C 03 00 00 F3 0F 5C C1 F3 0F 59 C3 ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? D9 81 10 03 00 00 D8 4D FC 8B E5 5D C3)
aobscanregion(bl2_movement_site,bl2_movement_scan+0x1D,bl2_movement_scan+0x27,D9 81 10 03 00 00 D8 4D FC 8B E5)
assert(bl2_movement_site,D9 81 10 03 00 00 D8 4D FC 8B E5)
alloc(bl2_movement_mem,0x1000,bl2_movement_site)
label(bl2_super_speed_at_3c)
label(bl2_super_speed_end)
label(bl2_super_speed_skip)
label(bl2_super_speed_off_at_3c)
label(bl2_super_speed_off_end)
label(bl2_super_speed_done)
label(bl2_super_jump_at_3c)
label(bl2_super_jump_end)
label(bl2_super_jump_skip)
label(bl2_super_jump_off_at_3c)
label(bl2_super_jump_off_end)
label(bl2_super_jump_done)
label(bl2_freeze_enemies_end)
label(bl2_freeze_enemies_skip)
label(bl2_freeze_enemies_off_end)
label(bl2_freeze_enemies_done)
label(bl2_movement_return)
label(bl2_super_speed)
label(bl2_super_speed_used)
label(bl2_super_jump)
label(bl2_super_jump_used)
label(bl2_freeze_enemies)
label(bl2_freeze_enemies_used)

bl2_movement_mem:
  cmp dword ptr [bl2_super_speed],1
  jne bl2_super_speed_skip
  mov dword ptr [bl2_super_speed_used],1
  cmp dword ptr [ecx],0x17d09d8
  je bl2_super_speed_at_3c
  cmp dword ptr [ecx+0x270],0
  je bl2_super_speed_end
  cmp dword ptr [ecx+0x278],0
  je bl2_super_speed_end
  cmp dword ptr [ecx+0x280],0
  je bl2_super_speed_end

bl2_super_speed_at_3c:
  mov dword ptr [ecx+0x310],0x40200000

bl2_super_speed_end:
  jmp bl2_super_speed_done

bl2_super_speed_skip:
  cmp dword ptr [bl2_super_speed_used],1
  jne bl2_super_speed_done
  cmp dword ptr [ecx],0x17d09d8
  je bl2_super_speed_off_at_3c
  cmp dword ptr [ecx+0x270],0
  je bl2_super_speed_off_end
  cmp dword ptr [ecx+0x278],0
  je bl2_super_speed_off_end
  cmp dword ptr [ecx+0x280],0
  je bl2_super_speed_off_end

bl2_super_speed_off_at_3c:
  mov dword ptr [ecx+0x310],0x3f800000

bl2_super_speed_off_end:

bl2_super_speed_done:
  cmp dword ptr [bl2_super_jump],1
  jne bl2_super_jump_skip
  mov dword ptr [bl2_super_jump_used],1
  cmp dword ptr [ecx],0x17d09d8
  je bl2_super_jump_at_3c
  cmp dword ptr [ecx+0x270],0
  je bl2_super_jump_end
  cmp dword ptr [ecx+0x278],0
  je bl2_super_jump_end
  cmp dword ptr [ecx+0x280],0
  je bl2_super_jump_end

bl2_super_jump_at_3c:
  mov dword ptr [ecx+0x2ec],0x453b8000

bl2_super_jump_end:
  jmp bl2_super_jump_done

bl2_super_jump_skip:
  cmp dword ptr [bl2_super_jump_used],1
  jne bl2_super_jump_done
  cmp dword ptr [ecx],0x17d09d8
  je bl2_super_jump_off_at_3c
  cmp dword ptr [ecx+0x270],0
  je bl2_super_jump_off_end
  cmp dword ptr [ecx+0x278],0
  je bl2_super_jump_off_end
  cmp dword ptr [ecx+0x280],0
  je bl2_super_jump_off_end

bl2_super_jump_off_at_3c:
  mov dword ptr [ecx+0x2ec],0x44480000

bl2_super_jump_off_end:

bl2_super_jump_done:
  cmp dword ptr [bl2_freeze_enemies],1
  jne bl2_freeze_enemies_skip
  mov dword ptr [bl2_freeze_enemies_used],1
  cmp dword ptr [ecx],0x17d09d8
  je bl2_freeze_enemies_end
  cmp dword ptr [ecx+0x270],0
  jne bl2_freeze_enemies_end
  cmp dword ptr [ecx+0x278],0
  jne bl2_freeze_enemies_end
  cmp dword ptr [ecx+0x280],0
  jne bl2_freeze_enemies_end
  mov dword ptr [ecx+0x310],0

bl2_freeze_enemies_end:
  jmp bl2_freeze_enemies_done

bl2_freeze_enemies_skip:
  cmp dword ptr [bl2_freeze_enemies_used],1
  jne bl2_freeze_enemies_done
  cmp dword ptr [ecx],0x17d09d8
  je bl2_freeze_enemies_off_end
  cmp dword ptr [ecx+0x270],0
  jne bl2_freeze_enemies_off_end
  cmp dword ptr [ecx+0x278],0
  jne bl2_freeze_enemies_off_end
  cmp dword ptr [ecx+0x280],0
  jne bl2_freeze_enemies_off_end
  mov dword ptr [ecx+0x310],0x3f800000

bl2_freeze_enemies_off_end:

bl2_freeze_enemies_done:
  fld dword ptr [ecx+0x310]
  fmul dword ptr [ebp-4]
  mov esp,ebp
  jmp bl2_movement_return

align 0x10
bl2_super_speed:
  dd 0

bl2_super_speed_used:
  dd 0

bl2_super_jump:
  dd 0

bl2_super_jump_used:
  dd 0

bl2_freeze_enemies:
  dd 0

bl2_freeze_enemies_used:
  dd 0

bl2_movement_site:
  jmp bl2_movement_mem
  nop 0x6
bl2_movement_return:

registersymbol(bl2_movement_site)
registersymbol(bl2_super_speed)
registersymbol(bl2_super_speed_used)
registersymbol(bl2_super_jump)
registersymbol(bl2_super_jump_used)
registersymbol(bl2_freeze_enemies)
registersymbol(bl2_freeze_enemies_used)

[DISABLE]
bl2_movement_site:
  db D9 81 10 03 00 00 D8 4D FC 8B E5

unregistersymbol(bl2_freeze_enemies_used)
unregistersymbol(bl2_freeze_enemies)
unregistersymbol(bl2_super_jump_used)
unregistersymbol(bl2_super_jump)
unregistersymbol(bl2_super_speed_used)
unregistersymbol(bl2_super_speed)
unregistersymbol(bl2_movement_site)
dealloc(bl2_movement_mem)
