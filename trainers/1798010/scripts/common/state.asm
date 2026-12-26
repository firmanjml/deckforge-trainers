[ENABLE]
aobscanmodule(mmbn_title_code,MMBN_LC1.exe,8B ?? ?? ?? ?? ?? ?? ?? 83 ?? 03 72 ?? 83 ?? FD 83 ?? 02 77)
aobscanmodule(mmbn_state_site,MMBN_LC1.exe,44 0F B7 80 00 00 00 05 ?? 8B ?? C1 ?? 0A 83 ?? 1F)
assert(mmbn_state_site,44 0F B7 80 00 00 00 05)
alloc(mmbn_state_mem,0x1000,mmbn_state_site)
label(mmbn_title_1)
label(mmbn_title_1_health)
label(mmbn_title_1_gauge)
label(mmbn_title_1_win)
label(mmbn_title_1_no_encounter)
label(mmbn_title_1_fast_encounter)
label(mmbn_title_1_zenny)
label(mmbn_title_1_zenny_write)
label(mmbn_title_1_zenny_end)
label(mmbn_title_2)
label(mmbn_title_2_health)
label(mmbn_title_2_gauge)
label(mmbn_title_2_win)
label(mmbn_title_2_no_encounter)
label(mmbn_title_2_fast_encounter)
label(mmbn_title_2_zenny)
label(mmbn_title_2_zenny_write)
label(mmbn_title_2_zenny_end)
label(mmbn_title_3)
label(mmbn_title_3_health)
label(mmbn_title_3_gauge)
label(mmbn_title_3_win)
label(mmbn_title_3_no_encounter)
label(mmbn_title_3_fast_encounter)
label(mmbn_title_3_zenny)
label(mmbn_title_3_zenny_write)
label(mmbn_title_3_zenny_end)
label(mmbn_bug_pieces_write)
label(mmbn_state_code)
label(mmbn_state_return)
label(mmbn_state_saved)
label(mmbn_god_mode)
label(mmbn_infinite_health)
label(mmbn_max_custom_gauge)
label(mmbn_instant_win)
label(mmbn_no_random_encounter)
label(mmbn_fast_random_encounter)
label(mmbn_zenny)
label(mmbn_bug_pieces)

mmbn_state_mem:
  mov r8,mmbn_title_code
  push rcx
  movsxd rcx,dword ptr [r8+2]
  lea r8,[r8+rcx+6]
  pop rcx
  mov r8d,[r8]
  cmp r8d,0
  je mmbn_title_1
  cmp r8d,1
  je mmbn_title_2
  cmp r8d,2
  je mmbn_title_3
  jmp mmbn_state_code

mmbn_title_1:
  cmp dword ptr [mmbn_god_mode],1
  jne mmbn_title_1_health
  cmp byte ptr [rax+0x9AD0],0x32
  jae mmbn_title_1_health
  mov byte ptr [rax+0x9AD0],0x64

mmbn_title_1_health:
  cmp dword ptr [mmbn_infinite_health],1
  jne mmbn_title_1_gauge
  mov word ptr [rax+0x68B0],0x270F

mmbn_title_1_gauge:
  cmp dword ptr [mmbn_max_custom_gauge],1
  jne mmbn_title_1_win
  cmp byte ptr [rax+0x66CF],1
  jbe mmbn_title_1_win
  mov byte ptr [rax+0x66CF],0x64

mmbn_title_1_win:
  cmp dword ptr [mmbn_instant_win],1
  jne mmbn_title_1_no_encounter
  mov word ptr [rax+0x6970],0
  mov word ptr [rax+0x6A30],0
  mov word ptr [rax+0x6AF0],0

mmbn_title_1_no_encounter:
  cmp dword ptr [mmbn_no_random_encounter],1
  jne mmbn_title_1_fast_encounter
  mov dword ptr [rax+0x40A4],0

mmbn_title_1_fast_encounter:
  cmp dword ptr [mmbn_fast_random_encounter],1
  jne mmbn_title_1_zenny
  cmp dword ptr [rax+0x40A4],1
  jle mmbn_title_1_zenny
  cmp dword ptr [rax+0x40A4],0x3E3
  jge mmbn_title_1_zenny
  mov dword ptr [rax+0x40A4],0x3E3

mmbn_title_1_zenny:
  mov r8d,[mmbn_zenny]
  test r8d,r8d
  jle mmbn_title_1_zenny_end
  cmp r8d,0xF423F
  jle mmbn_title_1_zenny_write
  mov r8d,0xF423F

mmbn_title_1_zenny_write:
  mov [rax+0x4074],r8d

mmbn_title_1_zenny_end:
  jmp mmbn_state_code

mmbn_title_2:
  cmp dword ptr [mmbn_god_mode],1
  jne mmbn_title_2_health
  cmp byte ptr [rax+0x83CA],0x32
  jae mmbn_title_2_health
  mov byte ptr [rax+0x83CA],0x64

mmbn_title_2_health:
  cmp dword ptr [mmbn_infinite_health],1
  jne mmbn_title_2_gauge
  mov word ptr [rax+0x83C4],0x270F

mmbn_title_2_gauge:
  cmp dword ptr [mmbn_max_custom_gauge],1
  jne mmbn_title_2_win
  cmp byte ptr [rax+0x80DD],1
  jbe mmbn_title_2_win
  mov byte ptr [rax+0x80DD],0x64

mmbn_title_2_win:
  cmp dword ptr [mmbn_instant_win],1
  jne mmbn_title_2_no_encounter
  mov word ptr [rax+0x8484],0
  mov word ptr [rax+0x8544],0
  mov word ptr [rax+0x8604],0

mmbn_title_2_no_encounter:
  cmp dword ptr [mmbn_no_random_encounter],1
  jne mmbn_title_2_fast_encounter
  mov dword ptr [rax+0x40AC],0

mmbn_title_2_fast_encounter:
  cmp dword ptr [mmbn_fast_random_encounter],1
  jne mmbn_title_2_zenny
  cmp dword ptr [rax+0x40AC],1
  jle mmbn_title_2_zenny
  cmp dword ptr [rax+0x40AC],0x3E3
  jge mmbn_title_2_zenny
  mov dword ptr [rax+0x40AC],0x3E3

mmbn_title_2_zenny:
  mov r8d,[mmbn_zenny]
  test r8d,r8d
  jle mmbn_title_2_zenny_end
  cmp r8d,0xF423F
  jle mmbn_title_2_zenny_write
  mov r8d,0xF423F

mmbn_title_2_zenny_write:
  mov [rax+0x4074],r8d

mmbn_title_2_zenny_end:
  jmp mmbn_state_code

mmbn_title_3:
  cmp dword ptr [mmbn_god_mode],1
  jne mmbn_title_3_health
  cmp byte ptr [rax+0xCA6A],0x32
  jae mmbn_title_3_health
  mov byte ptr [rax+0xCA6A],0x64

mmbn_title_3_health:
  cmp dword ptr [mmbn_infinite_health],1
  jne mmbn_title_3_gauge
  mov word ptr [rax+0xCA64],0x270F

mmbn_title_3_gauge:
  cmp dword ptr [mmbn_max_custom_gauge],1
  jne mmbn_title_3_win
  cmp byte ptr [rax+0x1221D],1
  jbe mmbn_title_3_win
  mov byte ptr [rax+0x1221D],0x64

mmbn_title_3_win:
  cmp dword ptr [mmbn_instant_win],1
  jne mmbn_title_3_no_encounter
  mov word ptr [rax+0xCB38],0
  mov word ptr [rax+0xCC0C],0
  mov word ptr [rax+0xCCE0],0

mmbn_title_3_no_encounter:
  cmp dword ptr [mmbn_no_random_encounter],1
  jne mmbn_title_3_fast_encounter
  mov dword ptr [rax+0x40AC],0

mmbn_title_3_fast_encounter:
  cmp dword ptr [mmbn_fast_random_encounter],1
  jne mmbn_title_3_zenny
  cmp dword ptr [rax+0x40AC],1
  jle mmbn_title_3_zenny
  cmp dword ptr [rax+0x40AC],0x3E3
  jge mmbn_title_3_zenny
  mov dword ptr [rax+0x40AC],0x3E3

mmbn_title_3_zenny:
  mov r8d,[mmbn_zenny]
  test r8d,r8d
  jle mmbn_title_3_zenny_end
  cmp r8d,0x98967F
  jle mmbn_title_3_zenny_write
  mov r8d,0x98967F

mmbn_title_3_zenny_write:
  mov [rax+0x4074],r8d

mmbn_title_3_zenny_end:
  mov r8d,[mmbn_bug_pieces]
  test r8d,r8d
  jle mmbn_state_code
  cmp r8d,0x1869F
  jle mmbn_bug_pieces_write
  mov r8d,0x1869F

mmbn_bug_pieces_write:
  mov [rax+0x4078],r8d

mmbn_state_code:
  readmem(mmbn_state_site,8)
  jmp mmbn_state_return

mmbn_state_saved:
  readmem(mmbn_state_site,8)

align 0x10
mmbn_god_mode:
  dd 0

mmbn_infinite_health:
  dd 0

mmbn_max_custom_gauge:
  dd 0

mmbn_instant_win:
  dd 0

mmbn_no_random_encounter:
  dd 0

mmbn_fast_random_encounter:
  dd 0

mmbn_zenny:
  dd 0

mmbn_bug_pieces:
  dd 0

mmbn_state_site:
  jmp mmbn_state_mem
  nop 0x3
mmbn_state_return:

registersymbol(mmbn_state_site)
registersymbol(mmbn_state_saved)
registersymbol(mmbn_god_mode)
registersymbol(mmbn_infinite_health)
registersymbol(mmbn_max_custom_gauge)
registersymbol(mmbn_instant_win)
registersymbol(mmbn_no_random_encounter)
registersymbol(mmbn_fast_random_encounter)
registersymbol(mmbn_zenny)
registersymbol(mmbn_bug_pieces)

[DISABLE]
mmbn_state_site:
  readmem(mmbn_state_saved,8)

unregistersymbol(mmbn_bug_pieces)
unregistersymbol(mmbn_zenny)
unregistersymbol(mmbn_fast_random_encounter)
unregistersymbol(mmbn_no_random_encounter)
unregistersymbol(mmbn_instant_win)
unregistersymbol(mmbn_max_custom_gauge)
unregistersymbol(mmbn_infinite_health)
unregistersymbol(mmbn_god_mode)
unregistersymbol(mmbn_state_saved)
unregistersymbol(mmbn_state_site)
dealloc(mmbn_state_mem)
