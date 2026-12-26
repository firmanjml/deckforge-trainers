[ENABLE]
aobscanmodule(ds2_max_health_code,DS2.exe,EB ?? C5 ?? 10 ?? ?? ?? ?? ?? C5 ?? 59 ?? ?? ?? 00 00 ?? F8 2F ?? 76 ?? C5 ?? 11 ?? ?? ?? 00 00)
aobscanmodule(ds2_endurance_code,DS2.exe,C5 FA 10 ?? ?? ?? 00 00 C5 FA 5E ?? EB ?? ?? ?? 57 ?? C5 FA 10 ?? ?? ?? 00 00 ?? F8 2F ?? 76 ?? C5 FA 10 ?? ?? ?? 00 00 ?? ?? 5E ?? ?? ?? 5D)
aobscanmodule(ds2_fatigue_code,DS2.exe,C5 ?? 10 ?? ?? ?? 00 00 C5 ?? 5E ?? ?? ?? 00 00 C5 ?? 10 ?? ?? ?? ?? ?? C5 ?? 10 ?? ?? ?? ?? ?? C5 ?? 5D)
aobscanmodule(ds2_life_site,DS2.exe,C5 FA 10 81 ?? ?? 00 00 ?? F8 2E ?? 7A ?? 75 ?? ?? F8 28 ?? EB ?? ?? 0F B6 ?? E9)
assert(ds2_life_site,C5 FA 10 81 ?? ?? 00 00)
alloc(ds2_life_mem,0x1000,ds2_life_site)
label(ds2_health_skip)
label(ds2_stamina_skip)
label(ds2_endurance_skip)
label(ds2_fatigue_skip)
label(ds2_life_code)
label(ds2_life_return)
label(ds2_life_saved)
label(ds2_player_life)
label(ds2_god_mode)
label(ds2_infinite_health)
label(ds2_infinite_consciousness)
label(ds2_infinite_stamina)
label(ds2_infinite_endurance)
label(ds2_no_fatigue)
aobscanmodule(ds2_health_write_scan,DS2.exe,EB ?? ?? ?? 5D ?? C5 F8 2F D8 C5 FA 11 87 ?? ?? 00 00)
aobscanregion(ds2_health_write_site,ds2_health_write_scan+0x6,ds2_health_write_scan+0x11,C5 F8 2F D8 C5 FA 11 87 ?? ?? 00 00)
assert(ds2_health_write_site,C5 F8 2F D8 C5 FA 11 87 ?? ?? 00 00)
alloc(ds2_health_write_mem,0x1000,ds2_health_write_site)
label(ds2_health_write_code)
label(ds2_health_write_return)
label(ds2_health_write_saved)
aobscanmodule(ds2_hit_check_site,DS2.exe,FF 50 ?? 84 C0 75 ?? ?? 8D ?? ?? ?? 8B ?? E8 ?? ?? ?? ?? ?? 8B ?? 24)
assert(ds2_hit_check_site,FF 50 ?? 84 C0)
alloc(ds2_hit_check_mem,0x1000,ds2_hit_check_site)
label(ds2_hit_check_code)
label(ds2_hit_check_return)
label(ds2_hit_check_saved)

ds2_life_mem:
  push rbx
  mov [ds2_player_life],rcx
  mov ebx,[ds2_god_mode]
  or ebx,[ds2_infinite_health]
  test ebx,ebx
  je ds2_health_skip
  db 48 8D 99 // lea rbx,[rcx+captured offset]
  readmem(ds2_max_health_code+0xE,4)
  movss xmm0,dword ptr [rbx]
  movss dword ptr [rbx-4],xmm0

ds2_health_skip:
  cmp dword ptr [ds2_infinite_stamina],1
  jne ds2_stamina_skip
  db 48 8D 99 // lea rbx,[rcx+captured offset]
  readmem(ds2_endurance_code+0x16,4)
  movss xmm0,dword ptr [rbx]
  movss dword ptr [rbx+8],xmm0

ds2_stamina_skip:
  cmp dword ptr [ds2_infinite_endurance],1
  jne ds2_endurance_skip
  db 48 8D 99 // lea rbx,[rcx+captured offset]
  readmem(ds2_endurance_code+0x4,4)
  movss xmm0,dword ptr [rbx+4]
  movss dword ptr [rbx],xmm0

ds2_endurance_skip:
  cmp dword ptr [ds2_no_fatigue],1
  jne ds2_fatigue_skip
  db 48 8D 99 // lea rbx,[rcx+captured offset]
  readmem(ds2_fatigue_code+0x4,4)
  mov dword ptr [rbx],0

ds2_fatigue_skip:
  cmp dword ptr [ds2_infinite_consciousness],1
  jne ds2_life_code
  db 48 8D 99 // lea rbx,[rcx+captured offset]
  readmem(ds2_life_site+0x4,4)
  movss xmm0,dword ptr [rbx+8]
  movss dword ptr [rbx],xmm0

ds2_life_code:
  pop rbx
  readmem(ds2_life_site,8)
  jmp ds2_life_return

ds2_life_saved:
  readmem(ds2_life_site,8)

align 0x10
ds2_player_life:
  dq 0

ds2_god_mode:
  dd 0

ds2_infinite_health:
  dd 0

ds2_infinite_consciousness:
  dd 0

ds2_infinite_stamina:
  dd 0

ds2_infinite_endurance:
  dd 0

ds2_no_fatigue:
  dd 0


ds2_health_write_mem:
  push rax
  mov eax,[ds2_god_mode]
  or eax,[ds2_infinite_health]
  test eax,eax
  je ds2_health_write_code
  cmp [ds2_player_life],rdi
  jne ds2_health_write_code
  db 48 8D 87 // lea rax,[rdi+health offset]
  readmem(ds2_health_write_site+0x8,4)
  movss xmm0,dword ptr [rax+4]

ds2_health_write_code:
  pop rax
  readmem(ds2_health_write_site,12)
  jmp ds2_health_write_return

ds2_health_write_saved:
  readmem(ds2_health_write_site,12)


ds2_hit_check_mem:
  readmem(ds2_hit_check_site,5)
  cmp dword ptr [ds2_god_mode],1
  jne ds2_hit_check_code
  mov al,1

ds2_hit_check_code:
  test al,al
  jmp ds2_hit_check_return

ds2_hit_check_saved:
  readmem(ds2_hit_check_site,5)

ds2_life_site:
  jmp ds2_life_mem
  nop 0x3
ds2_life_return:

ds2_health_write_site:
  jmp ds2_health_write_mem
  nop 0x7
ds2_health_write_return:

ds2_hit_check_site:
  jmp ds2_hit_check_mem
ds2_hit_check_return:

registersymbol(ds2_life_site)
registersymbol(ds2_life_saved)
registersymbol(ds2_player_life)
registersymbol(ds2_god_mode)
registersymbol(ds2_infinite_health)
registersymbol(ds2_infinite_consciousness)
registersymbol(ds2_infinite_stamina)
registersymbol(ds2_infinite_endurance)
registersymbol(ds2_no_fatigue)
registersymbol(ds2_health_write_site)
registersymbol(ds2_health_write_saved)
registersymbol(ds2_hit_check_site)
registersymbol(ds2_hit_check_saved)

[DISABLE]
ds2_life_site:
  readmem(ds2_life_saved,8)

ds2_health_write_site:
  readmem(ds2_health_write_saved,12)

ds2_hit_check_site:
  readmem(ds2_hit_check_saved,5)

unregistersymbol(ds2_no_fatigue)
unregistersymbol(ds2_infinite_endurance)
unregistersymbol(ds2_infinite_stamina)
unregistersymbol(ds2_infinite_consciousness)
unregistersymbol(ds2_infinite_health)
unregistersymbol(ds2_god_mode)
unregistersymbol(ds2_player_life)
unregistersymbol(ds2_life_saved)
unregistersymbol(ds2_life_site)
unregistersymbol(ds2_health_write_saved)
unregistersymbol(ds2_health_write_site)
unregistersymbol(ds2_hit_check_saved)
unregistersymbol(ds2_hit_check_site)
dealloc(ds2_life_mem)
dealloc(ds2_health_write_mem)
dealloc(ds2_hit_check_mem)
