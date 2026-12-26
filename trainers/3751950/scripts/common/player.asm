[ENABLE]
aobscanmodule(acbf_player_layout,ACBlackFlag.exe,74 ?? 48 39 ?? ?? 74 ?? ?? 8B ?? ?? ?? ?? 63 ?? ?? ?? C1 ?? ?? ?? 23)
aobscanmodule(acbf_player_site,ACBlackFlag.exe,48 8B 89 ?? ?? 00 00 48 83 ?? 18 C5 FA 10 ?? A8 01 0F 85 ?? ?? 00 00)
assert(acbf_player_site,48 8B 89 ?? ?? 00 00)
alloc(acbf_player_mem,0x1000,acbf_player_site)
label(acbf_player_code)
label(acbf_player_return)
label(acbf_player_saved)
label(acbf_bonus_health)
label(acbf_player_owner)
label(acbf_player_hit)
label(acbf_infinite_health)
label(acbf_god_mode)
aobscanmodule(acbf_hit_guard_site,ACBlackFlag.exe,48 8B 41 20 F6 40 0B 80 74 ?? ?? 8B ?? ?? 85 ?? 74 ?? F6 ?? ?? ?? 00 00 01 75 ?? ?? 8B ?? 24 ?? ?? 00 00 ?? ?? ?? E8 ?? ?? ?? ?? C5 F8 28)
assert(acbf_hit_guard_site,48 8B 41 20 F6 40 0B 80)
alloc(acbf_hit_guard_mem,0x1000,acbf_hit_guard_site)
label(acbf_hit_guard_code)
label(acbf_hit_guard_end)
label(acbf_hit_guard_return)
label(acbf_hit_guard_saved)

acbf_player_mem:
  push rbx
  push rdx
  db 48 8B 99 // mov rbx,[rcx+health offset]
  readmem(acbf_player_site+0x3,4)
  test rbx,rbx
  je acbf_player_code
  db 48 8B 51 // mov rdx,[rcx+owner offset]
  readmem(acbf_player_layout+0x5,1)
  mov [acbf_player_owner],rdx
  mov edx,[acbf_infinite_health]
  or edx,[acbf_god_mode]
  je acbf_player_code
  fld dword ptr [rbx+0x1C]
  fadd dword ptr [acbf_bonus_health]
  fstp dword ptr [rbx+0x18]

acbf_player_code:
  pop rdx
  pop rbx
  readmem(acbf_player_site,7)
  jmp acbf_player_return

acbf_player_saved:
  readmem(acbf_player_site,7)

align 0x10
acbf_bonus_health:
  dd 0x447A0000

acbf_player_owner:
  dq 0

acbf_player_hit:
  dd 0

acbf_infinite_health:
  dd 0

acbf_god_mode:
  dd 0


acbf_hit_guard_mem:
  mov dword ptr [acbf_player_hit],0
  mov rax,[acbf_player_owner]
  cmp rax,[rcx+0x20]
  jne acbf_hit_guard_code
  mov dword ptr [acbf_player_hit],1
  cmp dword ptr [acbf_god_mode],1
  jne acbf_hit_guard_code
  mov rax,[rcx+0x20]
  cmp rax,rax // take the branch that ignores the hit
  jmp acbf_hit_guard_end

acbf_hit_guard_code:
  readmem(acbf_hit_guard_site,8)

acbf_hit_guard_end:
  jmp acbf_hit_guard_return

acbf_hit_guard_saved:
  readmem(acbf_hit_guard_site,8)

acbf_player_site:
  jmp acbf_player_mem
  nop 0x2
acbf_player_return:

acbf_hit_guard_site:
  jmp acbf_hit_guard_mem
  nop 0x3
acbf_hit_guard_return:

registersymbol(acbf_player_site)
registersymbol(acbf_player_saved)
registersymbol(acbf_player_owner)
registersymbol(acbf_player_hit)
registersymbol(acbf_infinite_health)
registersymbol(acbf_god_mode)
registersymbol(acbf_hit_guard_site)
registersymbol(acbf_hit_guard_saved)

[DISABLE]
acbf_player_site:
  readmem(acbf_player_saved,7)

acbf_hit_guard_site:
  readmem(acbf_hit_guard_saved,8)

unregistersymbol(acbf_god_mode)
unregistersymbol(acbf_infinite_health)
unregistersymbol(acbf_player_hit)
unregistersymbol(acbf_player_owner)
unregistersymbol(acbf_player_saved)
unregistersymbol(acbf_player_site)
unregistersymbol(acbf_hit_guard_saved)
unregistersymbol(acbf_hit_guard_site)
dealloc(acbf_player_mem)
dealloc(acbf_hit_guard_mem)
