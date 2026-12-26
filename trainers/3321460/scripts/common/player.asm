[ENABLE]
aobscanmodule(cd_player_scan,CrimsonDesert.exe,0F B6 ?? ?? 8B ?? ?? 48 8B 58 40 48 8B 43 08 ?? 8D ?? 08 33 ?? ?? 85 ?? ?? 0F 44)
aobscanregion(cd_player_site,cd_player_scan+0x7,cd_player_scan+0xE,48 8B 58 40 48 8B 43 08)
assert(cd_player_site,48 8B 58 40 48 8B 43 08)
alloc(cd_player_mem,0x1000,cd_player_site)
label(cd_player_return)
label(cd_player_saved)
label(cd_player_component)
aobscanmodule(cd_stats_scan,CrimsonDesert.exe,48 8D ?? ?? 48 C1 E0 04 48 03 46 58 ?? 8B ?? 24)
aobscanregion(cd_stats_site,cd_stats_scan+0x4,cd_stats_scan+0xB,48 C1 E0 04 48 03 46 58)
assert(cd_stats_site,48 C1 E0 04 48 03 46 58)
alloc(cd_stats_mem,0x1000,cd_stats_site)
label(cd_stats_health)
label(cd_stats_max_health)
label(cd_stats_stamina)
label(cd_stats_max_stamina)
label(cd_stats_spirit)
label(cd_stats_max_spirit)
label(cd_stats_other)
label(cd_stats_code)
label(cd_stats_end)
label(cd_stats_return)
label(cd_stats_saved)
label(cd_stat_scale)
label(cd_infinite_health)
label(cd_max_health)
label(cd_infinite_stamina)
label(cd_max_stamina)
label(cd_infinite_spirit)
label(cd_max_spirit)
label(cd_stamina_index)
label(cd_spirit_index)

cd_player_mem:
  mov rbx,[rax+0x20]
  mov [cd_player_component],rbx
  readmem(cd_player_site,8)
  jmp cd_player_return

cd_player_saved:
  readmem(cd_player_site,8)

align 0x10
cd_player_component:
  dq 0


cd_stats_mem:
  readmem(cd_stats_site,8)
  cmp rax,0x10000000
  jb cd_stats_end
  push rbx
  push rcx
  mov ebx,[rax]
  mov rcx,[cd_player_component]
  cmp [rsi],rcx
  jne cd_stats_other
  test ebx,ebx
  je cd_stats_health
  cmp ebx,[cd_stamina_index]
  je cd_stats_stamina
  cmp ebx,[cd_spirit_index]
  je cd_stats_spirit
  jmp cd_stats_code

cd_stats_health:
  cmp dword ptr [cd_infinite_health],1
  jne cd_stats_max_health
  mov qword ptr [rax+8],0x3B9AC9FF // 999999999

cd_stats_max_health:
  mov ebx,[cd_max_health]
  test ebx,ebx
  jle cd_stats_code
  imul rbx,[cd_stat_scale]
  mov [rax+0x18],rbx
  jmp cd_stats_code

cd_stats_stamina:
  cmp dword ptr [cd_infinite_stamina],1
  jne cd_stats_max_stamina
  mov qword ptr [rax+8],0x3B9AC9FF // 999999999

cd_stats_max_stamina:
  mov ebx,[cd_max_stamina]
  test ebx,ebx
  jle cd_stats_code
  imul rbx,[cd_stat_scale]
  mov [rax+0x18],rbx
  jmp cd_stats_code

cd_stats_spirit:
  cmp dword ptr [cd_infinite_spirit],1
  jne cd_stats_max_spirit
  mov qword ptr [rax+8],0x3B9AC9FF // 999999999

cd_stats_max_spirit:
  mov ebx,[cd_max_spirit]
  test ebx,ebx
  jle cd_stats_code
  imul rbx,[cd_stat_scale]
  mov [rax+0x18],rbx
  jmp cd_stats_code

cd_stats_other:
  cmp dword ptr [cd_infinite_stamina],1
  jne cd_stats_code
  cmp ebx,[cd_stamina_index]
  jne cd_stats_code
  mov qword ptr [rax+8],0x3B9AC9FF // 999999999

cd_stats_code:
  pop rcx
  pop rbx

cd_stats_end:
  jmp cd_stats_return

cd_stats_saved:
  readmem(cd_stats_site,8)

align 0x10
cd_stat_scale:
  dq 0x3E8

cd_infinite_health:
  dd 0

cd_max_health:
  dd 0

cd_infinite_stamina:
  dd 0

cd_max_stamina:
  dd 0

cd_infinite_spirit:
  dd 0

cd_max_spirit:
  dd 0

cd_stamina_index:
  dd 0x19

cd_spirit_index:
  dd 0x1A

cd_player_site:
  jmp cd_player_mem
  nop 0x3
cd_player_return:

cd_stats_site:
  jmp cd_stats_mem
  nop 0x3
cd_stats_return:

registersymbol(cd_player_site)
registersymbol(cd_player_saved)
registersymbol(cd_player_component)
registersymbol(cd_stats_site)
registersymbol(cd_stats_saved)
registersymbol(cd_infinite_health)
registersymbol(cd_max_health)
registersymbol(cd_infinite_stamina)
registersymbol(cd_max_stamina)
registersymbol(cd_infinite_spirit)
registersymbol(cd_max_spirit)
registersymbol(cd_stamina_index)
registersymbol(cd_spirit_index)

[DISABLE]
cd_player_site:
  readmem(cd_player_saved,8)

cd_stats_site:
  readmem(cd_stats_saved,8)

unregistersymbol(cd_player_component)
unregistersymbol(cd_player_saved)
unregistersymbol(cd_player_site)
unregistersymbol(cd_spirit_index)
unregistersymbol(cd_stamina_index)
unregistersymbol(cd_max_spirit)
unregistersymbol(cd_infinite_spirit)
unregistersymbol(cd_max_stamina)
unregistersymbol(cd_infinite_stamina)
unregistersymbol(cd_max_health)
unregistersymbol(cd_infinite_health)
unregistersymbol(cd_stats_saved)
unregistersymbol(cd_stats_site)
dealloc(cd_player_mem)
dealloc(cd_stats_mem)
