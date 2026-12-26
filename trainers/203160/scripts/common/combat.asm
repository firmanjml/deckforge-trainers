[ENABLE]
aobscanmodule(tr_player_site,TombRaider.exe,81 C1 ?? ?? ?? ?? E8 ?? ?? ?? ?? D8 0D ?? ?? ?? ?? ?? ?? ?? ?? ?? E8 ?? ?? ?? ?? F3 0F)
assert(tr_player_site,81 C1 ?? ?? ?? ??)
alloc(tr_player_mem,0x1000,tr_player_site)
label(tr_player_code)
label(tr_player_return)
label(tr_player_saved)
label(tr_player_health)
label(tr_infinite_health)
label(tr_one_hit_kills)
aobscanmodule(tr_damage_site,TombRaider.exe,8B 5E 18 8B 46 1C 03 DF 3B)
assert(tr_damage_site,8B 5E 18 8B 46 1C)
alloc(tr_damage_mem,0x1000,tr_damage_site)
label(tr_damage_code)
label(tr_damage_return)
label(tr_damage_saved)

tr_player_mem:
  readmem(tr_player_site,6)
  mov [tr_player_health],ecx
  cmp dword ptr [tr_infinite_health],1
  jne tr_player_code
  push edx
  mov edx,[ecx+0x1C]
  mov [ecx+0x18],edx
  pop edx

tr_player_code:
  jmp tr_player_return

tr_player_saved:
  readmem(tr_player_site,6)

align 0x10
tr_player_health:
  dd 0

tr_infinite_health:
  dd 0

tr_one_hit_kills:
  dd 0


tr_damage_mem:
  test edi,edi
  jns tr_damage_code
  cmp dword ptr [tr_one_hit_kills],1
  jne tr_damage_code
  cmp [tr_player_health],esi
  je tr_damage_code
  mov edi,0xFF676981 // -9999999

tr_damage_code:
  readmem(tr_damage_site,6)
  jmp tr_damage_return

tr_damage_saved:
  readmem(tr_damage_site,6)

tr_player_site:
  jmp tr_player_mem
  nop 0x1
tr_player_return:

tr_damage_site:
  jmp tr_damage_mem
  nop 0x1
tr_damage_return:

registersymbol(tr_player_site)
registersymbol(tr_player_saved)
registersymbol(tr_player_health)
registersymbol(tr_infinite_health)
registersymbol(tr_one_hit_kills)
registersymbol(tr_damage_site)
registersymbol(tr_damage_saved)

[DISABLE]
tr_player_site:
  readmem(tr_player_saved,6)

tr_damage_site:
  readmem(tr_damage_saved,6)

unregistersymbol(tr_one_hit_kills)
unregistersymbol(tr_infinite_health)
unregistersymbol(tr_player_health)
unregistersymbol(tr_player_saved)
unregistersymbol(tr_player_site)
unregistersymbol(tr_damage_saved)
unregistersymbol(tr_damage_site)
dealloc(tr_player_mem)
dealloc(tr_damage_mem)
