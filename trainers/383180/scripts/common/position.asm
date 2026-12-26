[ENABLE]
aobscanmodule(dir_position_scan,gamedll_x64_rwdi.dll,80 BB ?? ?? ?? ?? 00 F3 0F 10 08 F3 0F 10 40 04)
aobscanregion(dir_position_site,dir_position_scan+0x7,dir_position_scan+0xF,F3 0F 10 08 F3 0F 10 40 04)
assert(dir_position_site,F3 0F 10 08 F3 0F 10 40 04)
alloc(dir_position_mem,0x1000,dir_position_site)
label(dir_teleport_check)
label(dir_undo_check)
label(dir_position_done)
label(dir_position_return)
label(dir_save_position)
label(dir_teleport)
label(dir_undo_teleport)
label(dir_saved_x)
label(dir_saved_y)
label(dir_saved_z)
label(dir_undo_x)
label(dir_undo_y)
label(dir_undo_z)
label(dir_position_object)

dir_position_mem:
  mov qword ptr [dir_position_object],rcx
  pushfq
  push rax
  cmp dword ptr [dir_save_position],1
  jne dir_teleport_check
  mov dword ptr [dir_save_position],0
  mov eax,dword ptr [rcx+0xBC]
  mov dword ptr [dir_saved_x],eax
  mov eax,dword ptr [rcx+0xC0]
  mov dword ptr [dir_saved_y],eax
  mov eax,dword ptr [rcx+0xC4]
  mov dword ptr [dir_saved_z],eax

dir_teleport_check:
  cmp dword ptr [dir_teleport],1
  jne dir_undo_check
  mov dword ptr [dir_teleport],0
  cmp dword ptr [dir_saved_x],0
  je dir_undo_check
  mov eax,dword ptr [rcx+0xBC]
  mov dword ptr [dir_undo_x],eax
  mov eax,dword ptr [rcx+0xC0]
  mov dword ptr [dir_undo_y],eax
  mov eax,dword ptr [rcx+0xC4]
  mov dword ptr [dir_undo_z],eax
  mov eax,dword ptr [dir_saved_x]
  mov dword ptr [rcx+0xBC],eax
  mov eax,dword ptr [dir_saved_y]
  mov dword ptr [rcx+0xC0],eax
  mov eax,dword ptr [dir_saved_z]
  mov dword ptr [rcx+0xC4],eax

dir_undo_check:
  cmp dword ptr [dir_undo_teleport],1
  jne dir_position_done
  mov dword ptr [dir_undo_teleport],0
  cmp dword ptr [dir_undo_x],0
  je dir_position_done
  mov eax,dword ptr [dir_undo_x]
  mov dword ptr [rcx+0xBC],eax
  mov eax,dword ptr [dir_undo_y]
  mov dword ptr [rcx+0xC0],eax
  mov eax,dword ptr [dir_undo_z]
  mov dword ptr [rcx+0xC4],eax

dir_position_done:
  pop rax
  popfq
  movss xmm1,dword ptr [rax]
  movss xmm0,dword ptr [rax+4]
  jmp dir_position_return

align 0x10
dir_save_position:
  dd 0

dir_teleport:
  dd 0

dir_undo_teleport:
  dd 0

dir_saved_x:
  dd 0

dir_saved_y:
  dd 0

dir_saved_z:
  dd 0

dir_undo_x:
  dd 0

dir_undo_y:
  dd 0

dir_undo_z:
  dd 0

dir_position_object:
  dq 0

dir_position_site:
  jmp dir_position_mem
  nop 0x4
dir_position_return:

registersymbol(dir_position_site)
registersymbol(dir_save_position)
registersymbol(dir_teleport)
registersymbol(dir_undo_teleport)
registersymbol(dir_saved_x)
registersymbol(dir_saved_y)
registersymbol(dir_saved_z)
registersymbol(dir_undo_x)
registersymbol(dir_undo_y)
registersymbol(dir_undo_z)
registersymbol(dir_position_object)

[DISABLE]
dir_position_site:
  db F3 0F 10 08 F3 0F 10 40 04

unregistersymbol(dir_position_object)
unregistersymbol(dir_undo_z)
unregistersymbol(dir_undo_y)
unregistersymbol(dir_undo_x)
unregistersymbol(dir_saved_z)
unregistersymbol(dir_saved_y)
unregistersymbol(dir_saved_x)
unregistersymbol(dir_undo_teleport)
unregistersymbol(dir_teleport)
unregistersymbol(dir_save_position)
unregistersymbol(dir_position_site)
dealloc(dir_position_mem)
