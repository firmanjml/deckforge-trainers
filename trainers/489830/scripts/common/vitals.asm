[ENABLE]
aobscanmodule(tes_vitals_layout,SkyrimSE.exe,48 81 C1 ?? ?? 00 00 48 85 C9 74 ?? F3 0F 10 04 ?? 48 83 C4)
aobscanmodule(tes_vitals_site,SkyrimSE.exe,48 8D 8B ?? ?? 00 00 48 8B 01 FF 50 ?? 44 8B 47 ?? BA ?? ?? 00 00)
assert(tes_vitals_site,48 8D 8B ?? ?? 00 00)
alloc(tes_vitals_mem,0x1000,tes_vitals_site)
label(tes_health_skip)
label(tes_magicka_skip)
label(tes_vitals_code)
label(tes_vitals_return)
label(tes_vitals_saved)
label(tes_player_vitals)
label(tes_infinite_health)
label(tes_infinite_magicka)
label(tes_infinite_stamina)
aobscanmodule(tes_damage_guard_site,SkyrimSE.exe,F3 0F 58 34 AF 83 FD 02 75)
assert(tes_damage_guard_site,F3 0F 58 34 AF)
alloc(tes_damage_guard_mem,0x1000,tes_damage_guard_site)
label(tes_damage_guard_code)
label(tes_damage_guard_return)
label(tes_damage_guard_saved)

tes_vitals_mem:
  db 48 8D 8B // lea rcx,[rbx+damage offset]
  readmem(tes_vitals_layout+0x3,4)
  add rcx,8
  mov [tes_player_vitals],rcx
  cmp dword ptr [tes_infinite_health],1
  jne tes_health_skip
  mov dword ptr [rcx],0

tes_health_skip:
  cmp dword ptr [tes_infinite_magicka],1
  jne tes_magicka_skip
  mov dword ptr [rcx+0xC],0

tes_magicka_skip:
  cmp dword ptr [tes_infinite_stamina],1
  jne tes_vitals_code
  mov dword ptr [rcx+0x18],0

tes_vitals_code:
  readmem(tes_vitals_site,7)
  jmp tes_vitals_return

tes_vitals_saved:
  readmem(tes_vitals_site,7)

align 0x10
tes_player_vitals:
  dq 0

tes_infinite_health:
  dd 0

tes_infinite_magicka:
  dd 0

tes_infinite_stamina:
  dd 0


tes_damage_guard_mem:
  push rax
  cmp dword ptr [tes_infinite_health],1
  jne tes_damage_guard_code
  lea rax,[rdi+rbp*4]
  cmp rax,[tes_player_vitals]
  jne tes_damage_guard_code
  movd eax,xmm6
  test eax,eax
  jns tes_damage_guard_code
  xorps xmm6,xmm6

tes_damage_guard_code:
  pop rax
  addss xmm6,dword ptr [rdi+rbp*4]
  jmp tes_damage_guard_return

tes_damage_guard_saved:
  readmem(tes_damage_guard_site,5)

tes_vitals_site:
  jmp tes_vitals_mem
  nop 0x2
tes_vitals_return:

tes_damage_guard_site:
  jmp tes_damage_guard_mem
tes_damage_guard_return:

registersymbol(tes_vitals_site)
registersymbol(tes_vitals_saved)
registersymbol(tes_player_vitals)
registersymbol(tes_infinite_health)
registersymbol(tes_infinite_magicka)
registersymbol(tes_infinite_stamina)
registersymbol(tes_damage_guard_site)
registersymbol(tes_damage_guard_saved)

[DISABLE]
tes_vitals_site:
  readmem(tes_vitals_saved,7)

tes_damage_guard_site:
  readmem(tes_damage_guard_saved,5)

unregistersymbol(tes_infinite_stamina)
unregistersymbol(tes_infinite_magicka)
unregistersymbol(tes_infinite_health)
unregistersymbol(tes_player_vitals)
unregistersymbol(tes_vitals_saved)
unregistersymbol(tes_vitals_site)
unregistersymbol(tes_damage_guard_saved)
unregistersymbol(tes_damage_guard_site)
dealloc(tes_vitals_mem)
dealloc(tes_damage_guard_mem)
