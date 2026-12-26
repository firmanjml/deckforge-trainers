[ENABLE]
aobscanmodule(w3_progression_hook_scan,witcher3.exe,FF ?? 10 0F AF ?? 8B EB 49 03 2E)
aobscanregion(w3_progression_hook_site,w3_progression_hook_scan+0x6,w3_progression_hook_scan+0xA,8B EB 49 03 2E)
assert(w3_progression_hook_site,8B EB 49 03 2E)
alloc(w3_progression_hook_mem,0x1000,w3_progression_hook_site)
label(w3_progression_hook_return)
label(w3_progression_hook_is_player_progression)
label(w3_progression_hook_code)
label(w3_progression_hook_skip_code)
label(w3_change_exp)
label(w3_skill_points)

w3_progression_hook_mem:
  cmp dword ptr [w3_change_exp],0x0
  jne @f
  cmp dword ptr [w3_skill_points],0x0
  jl w3_progression_hook_skip_code
@@:
  push rbx
  push rcx
  push rdx
  mov rbx,r14
  mov rdx,[rbx]
  test rdx,rdx
  je w3_progression_hook_code
  mov rcx,0x3E800000002
  cmp [rdx+0x10],rcx
  jne @f
  mov rcx,0x7D000000003
  cmp [rdx+0x20],rcx
  jne @f
  mov rcx,0x23280000000A
  cmp [rdx+0x90],rcx
  je w3_progression_hook_is_player_progression
@@:
  mov rcx,0x3E800000002
  cmp [rdx+0x20],rcx
  jne w3_progression_hook_code
  mov rcx,0x7D000000003
  cmp [rdx+0x30],rcx
  jne w3_progression_hook_code
  mov rcx,0x23280000000A
  cmp [rdx+0xA0],rcx
  jne w3_progression_hook_code

w3_progression_hook_is_player_progression:
  mov rdx,[rbx+0x10]
  cmp rdx,0x100000
  jbe w3_progression_hook_code
  mov ecx,[w3_change_exp]
  test ecx,ecx
  je @f
  add [rdx+0x8],ecx
  mov dword ptr [w3_change_exp],0x0
@@:
  mov ecx,[w3_skill_points]
  cmp ecx,0x0
  jl w3_progression_hook_code
  mov [rdx],ecx
  mov dword ptr [w3_skill_points],-0x1

w3_progression_hook_code:
  pop rdx
  pop rcx
  pop rbx

w3_progression_hook_skip_code:
  mov ebp,ebx
  add rbp,[r14]
  jmp w3_progression_hook_return

align 0x10
w3_change_exp:
  dd 0

w3_skill_points:
  dd 0xFFFFFFFF

w3_progression_hook_site:
  jmp w3_progression_hook_mem
w3_progression_hook_return:
registersymbol(w3_progression_hook_site)
registersymbol(w3_change_exp)
registersymbol(w3_skill_points)

[DISABLE]
w3_progression_hook_site:
  db 8B EB 49 03 2E
unregistersymbol(w3_skill_points)
unregistersymbol(w3_change_exp)
unregistersymbol(w3_progression_hook_site)
dealloc(w3_progression_hook_mem)
