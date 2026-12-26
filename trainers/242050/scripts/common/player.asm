[ENABLE]
aobscanmodule(ac4_player_site,AC4BFSP.exe,8B 46 08 8B 48 0C 8D 55 ?? 89 4D ?? 52 8D 4D)
assert(ac4_player_site,8B 46 08 8B 48 0C)
alloc(ac4_player_mem,0x1000,ac4_player_site)
label(ac4_player_at_1b)
label(ac4_player_at_7a)
label(ac4_player_at_91)
label(ac4_player_at_af)
label(ac4_player_at_c8)
label(ac4_player_at_e1)
label(ac4_player_at_102)
label(ac4_player_at_11e)
label(ac4_player_at_13a)
label(ac4_player_at_15a)
label(ac4_player_at_172)
label(ac4_player_at_18a)
label(ac4_player_at_1a2)
label(ac4_player_at_1ba)
label(ac4_player_at_1d2)
label(ac4_player_return)
label(ac4_infinite_health)
label(ac4_infinite_ammo)
label(ac4_infinite_smoke_bombs)
label(ac4_infinite_sleep_darts)
label(ac4_infinite_berserk_darts)
label(ac4_money)
label(ac4_sugar)
label(ac4_rum)
label(ac4_cloth)
label(ac4_wood)
label(ac4_metal)
label(ac4_infinite_heavy_shot)
label(ac4_infinite_mortar)
label(ac4_infinite_fire_barrels)
label(ac4_infinite_crew)
label(ac4_player)
label(ac4_money_item)

ac4_player_mem:
  mov eax,dword ptr [esi+8]
  mov ecx,dword ptr [eax+0xc]
  mov dword ptr [ac4_player],ecx
  cmp dword ptr [ac4_infinite_health],1
  jne ac4_player_at_1b
  mov word ptr [ecx+0x5c],0x3e8

ac4_player_at_1b:
  push eax
  push ebx
  push edx
  push edi
  mov edi,0x100000
  mov ebx,dword ptr [ecx+0x20]
  cmp ebx,edi
  jbe ac4_player_at_1d2
  mov ebx,dword ptr [ebx+0x5c]
  cmp ebx,edi
  jbe ac4_player_at_1d2
  mov ebx,dword ptr [ebx]
  cmp ebx,edi
  jbe ac4_player_at_1d2
  cmp word ptr [ebx+0x12],0x28
  jb ac4_player_at_1d2
  mov eax,dword ptr [ebx+0xc]
  cmp eax,edi
  jbe ac4_player_at_1d2
  mov ebx,dword ptr [eax]
  mov dword ptr [ac4_money_item],ebx
  mov edx,dword ptr [ac4_money]
  cmp edx,0
  jle ac4_player_at_7a
  cmp ebx,edi
  jbe ac4_player_at_7a
  cmp dword ptr [ebx+0xc],0
  jle ac4_player_at_7a
  mov dword ptr [ebx+0xc],edx

ac4_player_at_7a:
  cmp dword ptr [ac4_infinite_ammo],1
  jne ac4_player_at_91
  mov ebx,dword ptr [eax+0x40]
  cmp ebx,edi
  jbe ac4_player_at_91
  mov dword ptr [ebx+0xc],0x1e

ac4_player_at_91:
  mov edx,0xf
  cmp dword ptr [ac4_infinite_smoke_bombs],1
  jne ac4_player_at_af
  mov ebx,dword ptr [eax+4]
  cmp ebx,edi
  jbe ac4_player_at_af
  cmp dword ptr [ebx+0xc],0
  jle ac4_player_at_af
  mov dword ptr [ebx+0xc],edx

ac4_player_at_af:
  cmp dword ptr [ac4_infinite_sleep_darts],1
  jne ac4_player_at_c8
  mov ebx,dword ptr [eax+0x78]
  cmp ebx,edi
  jbe ac4_player_at_c8
  cmp dword ptr [ebx+0xc],0
  jle ac4_player_at_c8
  mov dword ptr [ebx+0xc],edx

ac4_player_at_c8:
  cmp dword ptr [ac4_infinite_berserk_darts],1
  jne ac4_player_at_e1
  mov ebx,dword ptr [eax+0x7c]
  cmp ebx,edi
  jbe ac4_player_at_e1
  cmp dword ptr [ebx+0xc],0
  jle ac4_player_at_e1
  mov dword ptr [ebx+0xc],edx

ac4_player_at_e1:
  mov edx,0x28
  cmp dword ptr [ac4_infinite_crew],1
  jne ac4_player_at_102
  mov ebx,dword ptr [eax+0x80]
  cmp ebx,edi
  jbe ac4_player_at_102
  cmp dword ptr [ebx+0xc],0
  jle ac4_player_at_102
  mov dword ptr [ebx+0xc],edx

ac4_player_at_102:
  cmp dword ptr [ac4_infinite_heavy_shot],1
  jne ac4_player_at_11e
  mov ebx,dword ptr [eax+0x88]
  cmp ebx,edi
  jbe ac4_player_at_11e
  cmp dword ptr [ebx+0xc],0
  jle ac4_player_at_11e
  mov dword ptr [ebx+0xc],edx

ac4_player_at_11e:
  cmp dword ptr [ac4_infinite_fire_barrels],1
  jne ac4_player_at_13a
  mov ebx,dword ptr [eax+0x8c]
  cmp ebx,edi
  jbe ac4_player_at_13a
  cmp dword ptr [ebx+0xc],0
  jle ac4_player_at_13a
  mov dword ptr [ebx+0xc],edx

ac4_player_at_13a:
  cmp dword ptr [ac4_infinite_mortar],1
  jne ac4_player_at_15a
  mov ebx,dword ptr [eax+0x84]
  cmp ebx,edi
  jbe ac4_player_at_15a
  cmp dword ptr [ebx+0xc],0
  jle ac4_player_at_15a
  mov dword ptr [ebx+0xc],0x14

ac4_player_at_15a:
  mov edx,dword ptr [ac4_sugar]
  cmp edx,0
  jle ac4_player_at_172
  mov ebx,dword ptr [eax+0x9c]
  cmp ebx,edi
  jbe ac4_player_at_172
  mov dword ptr [ebx+0xc],edx

ac4_player_at_172:
  mov edx,dword ptr [ac4_rum]
  cmp edx,0
  jle ac4_player_at_18a
  mov ebx,dword ptr [eax+0x98]
  cmp ebx,edi
  jbe ac4_player_at_18a
  mov dword ptr [ebx+0xc],edx

ac4_player_at_18a:
  mov edx,dword ptr [ac4_cloth]
  cmp edx,0
  jle ac4_player_at_1a2
  mov ebx,dword ptr [eax+0x90]
  cmp ebx,edi
  jbe ac4_player_at_1a2
  mov dword ptr [ebx+0xc],edx

ac4_player_at_1a2:
  mov edx,dword ptr [ac4_wood]
  cmp edx,0
  jle ac4_player_at_1ba
  mov ebx,dword ptr [eax+0xa0]
  cmp ebx,edi
  jbe ac4_player_at_1ba
  mov dword ptr [ebx+0xc],edx

ac4_player_at_1ba:
  mov edx,dword ptr [ac4_metal]
  cmp edx,0
  jle ac4_player_at_1d2
  mov ebx,dword ptr [eax+0x94]
  cmp ebx,edi
  jbe ac4_player_at_1d2
  mov dword ptr [ebx+0xc],edx

ac4_player_at_1d2:
  pop edi
  pop edx
  pop ebx
  pop eax
  jmp ac4_player_return

align 0x10
ac4_infinite_health:
  dd 0

ac4_infinite_ammo:
  dd 0

ac4_infinite_smoke_bombs:
  dd 0

ac4_infinite_sleep_darts:
  dd 0

ac4_infinite_berserk_darts:
  dd 0

ac4_money:
  dd 0

ac4_sugar:
  dd 0

ac4_rum:
  dd 0

ac4_cloth:
  dd 0

ac4_wood:
  dd 0

ac4_metal:
  dd 0

ac4_infinite_heavy_shot:
  dd 0

ac4_infinite_mortar:
  dd 0

ac4_infinite_fire_barrels:
  dd 0

ac4_infinite_crew:
  dd 0

ac4_player:
  dd 0

ac4_money_item:
  dd 0

ac4_player_site:
  jmp ac4_player_mem
  nop 0x1
ac4_player_return:

registersymbol(ac4_player_site)
registersymbol(ac4_infinite_health)
registersymbol(ac4_infinite_ammo)
registersymbol(ac4_infinite_smoke_bombs)
registersymbol(ac4_infinite_sleep_darts)
registersymbol(ac4_infinite_berserk_darts)
registersymbol(ac4_money)
registersymbol(ac4_sugar)
registersymbol(ac4_rum)
registersymbol(ac4_cloth)
registersymbol(ac4_wood)
registersymbol(ac4_metal)
registersymbol(ac4_infinite_heavy_shot)
registersymbol(ac4_infinite_mortar)
registersymbol(ac4_infinite_fire_barrels)
registersymbol(ac4_infinite_crew)
registersymbol(ac4_player)
registersymbol(ac4_money_item)

[DISABLE]
ac4_player_site:
  db 8B 46 08 8B 48 0C

unregistersymbol(ac4_money_item)
unregistersymbol(ac4_player)
unregistersymbol(ac4_infinite_crew)
unregistersymbol(ac4_infinite_fire_barrels)
unregistersymbol(ac4_infinite_mortar)
unregistersymbol(ac4_infinite_heavy_shot)
unregistersymbol(ac4_metal)
unregistersymbol(ac4_wood)
unregistersymbol(ac4_cloth)
unregistersymbol(ac4_rum)
unregistersymbol(ac4_sugar)
unregistersymbol(ac4_money)
unregistersymbol(ac4_infinite_berserk_darts)
unregistersymbol(ac4_infinite_sleep_darts)
unregistersymbol(ac4_infinite_smoke_bombs)
unregistersymbol(ac4_infinite_ammo)
unregistersymbol(ac4_infinite_health)
unregistersymbol(ac4_player_site)
dealloc(ac4_player_mem)
