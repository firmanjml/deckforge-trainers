[ENABLE]
aobscanmodule(sd_player_data_hook_site,SDHDShip.exe,48 63 D2 8B 84 90 ?? ?? 00 00 C3)
assert(sd_player_data_hook_site,48 63 D2 8B 84 90 ?? ?? 00 00)
alloc(sd_player_data_hook_mem,0x1000,sd_player_data_hook_site)
label(sd_player_data_hook_return)
label(sd_player_data_hook_saved)
label(sd_player_data_hook_setvalue)
label(sd_player_data_hook_code)
label(sd_money)
label(sd_cop_exp)
label(sd_cop_pts)
label(sd_triad_exp)
label(sd_triad_pts)
label(sd_melee_pts)
label(sd_edit_face)

sd_player_data_hook_mem:
  push rbx
  push rcx
  movsxd rdx,edx
  db 48 8D 84 90 // lea rax,[rax+rdx*4+s1]
  readmem(sd_player_data_hook_site+0x6,4)
  cmp edx,0x3E
  jne @f
  lea rbx,[sd_money]
  jmp sd_player_data_hook_setvalue
@@:
  cmp edx,0x1E
  jne @f
  lea rbx,[sd_cop_exp]
  jmp sd_player_data_hook_setvalue
@@:
  cmp edx,0x15
  jne @f
  lea rbx,[sd_cop_pts]
  jmp sd_player_data_hook_setvalue
@@:
  cmp edx,0x1F
  jne @f
  lea rbx,[sd_triad_exp]
  jmp sd_player_data_hook_setvalue
@@:
  cmp edx,0x14
  jne @f
  lea rbx,[sd_triad_pts]
  jmp sd_player_data_hook_setvalue
@@:
  cmp edx,0x13
  jne @f
  lea rbx,[sd_melee_pts]
  jmp sd_player_data_hook_setvalue
@@:
  cmp edx,0x1D
  jne @f
  lea rbx,[sd_edit_face]
  jmp sd_player_data_hook_setvalue
@@:
  jmp sd_player_data_hook_code

sd_player_data_hook_setvalue:
  mov ecx,[rbx]
  cmp ecx,0x0
  jle sd_player_data_hook_code
  mov dword ptr [rbx],0x0
  mov [rax],ecx

sd_player_data_hook_code:
  mov eax,[rax]
  pop rcx
  pop rbx
  jmp sd_player_data_hook_return

align 0x10
sd_money:
  dd 0

sd_cop_exp:
  dd 0

sd_cop_pts:
  dd 0

sd_triad_exp:
  dd 0

sd_triad_pts:
  dd 0

sd_melee_pts:
  dd 0

sd_edit_face:
  dd 0

sd_player_data_hook_saved:
  readmem(sd_player_data_hook_site,10)

sd_player_data_hook_site:
  jmp sd_player_data_hook_mem
  nop 0x5
sd_player_data_hook_return:
registersymbol(sd_player_data_hook_site)
registersymbol(sd_player_data_hook_saved)
registersymbol(sd_money)
registersymbol(sd_cop_exp)
registersymbol(sd_cop_pts)
registersymbol(sd_triad_exp)
registersymbol(sd_triad_pts)
registersymbol(sd_melee_pts)
registersymbol(sd_edit_face)

[DISABLE]
sd_player_data_hook_site:
  readmem(sd_player_data_hook_saved,10)
unregistersymbol(sd_edit_face)
unregistersymbol(sd_melee_pts)
unregistersymbol(sd_triad_pts)
unregistersymbol(sd_triad_exp)
unregistersymbol(sd_cop_pts)
unregistersymbol(sd_cop_exp)
unregistersymbol(sd_money)
unregistersymbol(sd_player_data_hook_saved)
unregistersymbol(sd_player_data_hook_site)
dealloc(sd_player_data_hook_mem)
