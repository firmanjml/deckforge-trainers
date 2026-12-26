[ENABLE]
aobscanmodule(fl_damage_scan,007FirstLight.exe,48 8B CE ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? E8 ?? ?? ?? ?? 80 7D 00 00 ?? ?? ?? ??)
aobscanregion(fl_damage_site,fl_damage_scan+0x1D,fl_damage_scan+0x24,80 7D 00 00 ?? ?? ?? ??)
assert(fl_damage_site,80 7D 00 00 ?? ?? ?? ??)
alloc(fl_damage_mem,0x1000,fl_damage_site)
label(fl_damage_health)
label(fl_damage_enemy)
label(fl_damage_one_hit)
label(fl_damage_code)
label(fl_damage_return)
label(fl_damage_saved)
label(fl_damage_scratch)
label(fl_damage_lethal)
label(fl_damage_kill)
label(fl_damage_multiplier)
label(fl_damage_defense)

fl_damage_mem:
  push rax
  mov eax,[fl_player_id]
  test rsi,rsi
  je fl_damage_code
  cmp [rsi],eax
  jne fl_damage_enemy
  cmp dword ptr [fl_damage_defense],0
  jle fl_damage_health
  divss xmm0,dword ptr [fl_damage_defense]

fl_damage_health:
  cmp dword ptr [fl_infinite_health],1
  jne fl_damage_code
  movss xmm0,dword ptr [fl_damage_scratch]
  jmp fl_damage_code

fl_damage_enemy:
  cmp dword ptr [fl_damage_multiplier],0
  jle fl_damage_one_hit
  mulss xmm0,dword ptr [fl_damage_multiplier]

fl_damage_one_hit:
  cmp dword ptr [fl_damage_kill],1
  jne fl_damage_code
  movss xmm0,dword ptr [fl_damage_lethal]

fl_damage_code:
  pop rax
  readmem(fl_damage_site,8)
  jmp fl_damage_return

fl_damage_saved:
  readmem(fl_damage_site,8)

align 0x10
fl_damage_scratch:
  dd 0x3C23D70A

fl_damage_lethal:
  dd 0x497423F0

fl_damage_kill:
  dd 0

fl_damage_multiplier:
  dd 0

fl_damage_defense:
  dd 0

fl_damage_site:
  jmp fl_damage_mem
  nop 0x3
fl_damage_return:

registersymbol(fl_damage_site)
registersymbol(fl_damage_saved)
registersymbol(fl_damage_kill)
registersymbol(fl_damage_multiplier)
registersymbol(fl_damage_defense)

[DISABLE]
fl_damage_site:
  readmem(fl_damage_saved,8)

unregistersymbol(fl_damage_defense)
unregistersymbol(fl_damage_multiplier)
unregistersymbol(fl_damage_kill)
unregistersymbol(fl_damage_saved)
unregistersymbol(fl_damage_site)
dealloc(fl_damage_mem)
