[ENABLE]
aobscanmodule(di_position_scan,gamedll_x64_rwdi.dll,80 BB ?? ?? ?? ?? 00 F3 0F 10 08 F3 0F 10 40 04)
aobscanregion(di_position_site,di_position_scan+0x7,di_position_scan+0xF,F3 0F 10 08 F3 0F 10 40 04)
assert(di_position_site,F3 0F 10 08 F3 0F 10 40 04)
alloc(di_position_mem,0x1000,di_position_site)
label(di_teleport_check)
label(di_undo_check)
label(di_position_done)
label(di_position_return)
label(di_save_position)
label(di_teleport)
label(di_undo_teleport)
label(di_saved_x)
label(di_saved_y)
label(di_saved_z)
label(di_undo_x)
label(di_undo_y)
label(di_undo_z)
label(di_position_object)

di_position_mem:
  mov qword ptr [di_position_object],rcx
  pushfq
  push rax
  cmp dword ptr [di_save_position],1
  jne di_teleport_check
  mov dword ptr [di_save_position],0
  mov eax,dword ptr [rcx+0xBC]
  mov dword ptr [di_saved_x],eax
  mov eax,dword ptr [rcx+0xC0]
  mov dword ptr [di_saved_y],eax
  mov eax,dword ptr [rcx+0xC4]
  mov dword ptr [di_saved_z],eax

di_teleport_check:
  cmp dword ptr [di_teleport],1
  jne di_undo_check
  mov dword ptr [di_teleport],0
  cmp dword ptr [di_saved_x],0
  je di_undo_check
  mov eax,dword ptr [rcx+0xBC]
  mov dword ptr [di_undo_x],eax
  mov eax,dword ptr [rcx+0xC0]
  mov dword ptr [di_undo_y],eax
  mov eax,dword ptr [rcx+0xC4]
  mov dword ptr [di_undo_z],eax
  mov eax,dword ptr [di_saved_x]
  mov dword ptr [rcx+0xBC],eax
  mov eax,dword ptr [di_saved_y]
  mov dword ptr [rcx+0xC0],eax
  mov eax,dword ptr [di_saved_z]
  mov dword ptr [rcx+0xC4],eax

di_undo_check:
  cmp dword ptr [di_undo_teleport],1
  jne di_position_done
  mov dword ptr [di_undo_teleport],0
  cmp dword ptr [di_undo_x],0
  je di_position_done
  mov eax,dword ptr [di_undo_x]
  mov dword ptr [rcx+0xBC],eax
  mov eax,dword ptr [di_undo_y]
  mov dword ptr [rcx+0xC0],eax
  mov eax,dword ptr [di_undo_z]
  mov dword ptr [rcx+0xC4],eax

di_position_done:
  pop rax
  popfq
  movss xmm1,dword ptr [rax]
  movss xmm0,dword ptr [rax+4]
  jmp di_position_return

align 0x10
di_save_position:
  dd 0

di_teleport:
  dd 0

di_undo_teleport:
  dd 0

di_saved_x:
  dd 0

di_saved_y:
  dd 0

di_saved_z:
  dd 0

di_undo_x:
  dd 0

di_undo_y:
  dd 0

di_undo_z:
  dd 0

di_position_object:
  dq 0

di_position_site:
  jmp di_position_mem
  nop 0x4
di_position_return:

registersymbol(di_position_site)
registersymbol(di_save_position)
registersymbol(di_teleport)
registersymbol(di_undo_teleport)
registersymbol(di_saved_x)
registersymbol(di_saved_y)
registersymbol(di_saved_z)
registersymbol(di_undo_x)
registersymbol(di_undo_y)
registersymbol(di_undo_z)
registersymbol(di_position_object)

[DISABLE]
di_position_site:
  db F3 0F 10 08 F3 0F 10 40 04

unregistersymbol(di_position_object)
unregistersymbol(di_undo_z)
unregistersymbol(di_undo_y)
unregistersymbol(di_undo_x)
unregistersymbol(di_saved_z)
unregistersymbol(di_saved_y)
unregistersymbol(di_saved_x)
unregistersymbol(di_undo_teleport)
unregistersymbol(di_teleport)
unregistersymbol(di_save_position)
unregistersymbol(di_position_site)
dealloc(di_position_mem)
