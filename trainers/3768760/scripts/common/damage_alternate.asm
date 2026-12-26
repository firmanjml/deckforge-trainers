[ENABLE]
aobscanmodule(fl_damage_alternate_scan,007FirstLight.exe,49 8B CE ?? ?? ?? ?? ?? ?? ?? ?? ?? E8 ?? ?? ?? ?? 80 BD ?? ?? 00 00 00)
aobscanregion(fl_damage_alternate_site,fl_damage_alternate_scan+0x11,fl_damage_alternate_scan+0x17,80 BD ?? ?? 00 00 00)
assert(fl_damage_alternate_site,80 BD ?? ?? 00 00 00)
alloc(fl_damage_alternate_mem,0x1000,fl_damage_alternate_site)
label(fl_damage_alternate_health)
label(fl_damage_alternate_enemy)
label(fl_damage_alternate_one_hit)
label(fl_damage_alternate_code)
label(fl_damage_alternate_return)
label(fl_damage_alternate_saved)
label(fl_damage_alternate_scratch)
label(fl_damage_alternate_lethal)
label(fl_damage_alternate_kill)
label(fl_damage_alternate_multiplier)
label(fl_damage_alternate_defense)

fl_damage_alternate_mem:
  push rax
  mov eax,[fl_player_id]
  test r14,r14
  je fl_damage_alternate_code
  cmp [r14],eax
  jne fl_damage_alternate_enemy
  cmp dword ptr [fl_damage_alternate_defense],0
  jle fl_damage_alternate_health
  divss xmm0,dword ptr [fl_damage_alternate_defense]

fl_damage_alternate_health:
  cmp dword ptr [fl_infinite_health],1
  jne fl_damage_alternate_code
  movss xmm0,dword ptr [fl_damage_alternate_scratch]
  jmp fl_damage_alternate_code

fl_damage_alternate_enemy:
  cmp dword ptr [fl_damage_alternate_multiplier],0
  jle fl_damage_alternate_one_hit
  mulss xmm0,dword ptr [fl_damage_alternate_multiplier]

fl_damage_alternate_one_hit:
  cmp dword ptr [fl_damage_alternate_kill],1
  jne fl_damage_alternate_code
  movss xmm0,dword ptr [fl_damage_alternate_lethal]

fl_damage_alternate_code:
  pop rax
  readmem(fl_damage_alternate_site,7)
  jmp fl_damage_alternate_return

fl_damage_alternate_saved:
  readmem(fl_damage_alternate_site,7)

align 0x10
fl_damage_alternate_scratch:
  dd 0x3C23D70A

fl_damage_alternate_lethal:
  dd 0x497423F0

fl_damage_alternate_kill:
  dd 0

fl_damage_alternate_multiplier:
  dd 0

fl_damage_alternate_defense:
  dd 0

fl_damage_alternate_site:
  jmp fl_damage_alternate_mem
  nop 0x2
fl_damage_alternate_return:

registersymbol(fl_damage_alternate_site)
registersymbol(fl_damage_alternate_saved)
registersymbol(fl_damage_alternate_kill)
registersymbol(fl_damage_alternate_multiplier)
registersymbol(fl_damage_alternate_defense)

[DISABLE]
fl_damage_alternate_site:
  readmem(fl_damage_alternate_saved,7)

unregistersymbol(fl_damage_alternate_defense)
unregistersymbol(fl_damage_alternate_multiplier)
unregistersymbol(fl_damage_alternate_kill)
unregistersymbol(fl_damage_alternate_saved)
unregistersymbol(fl_damage_alternate_site)
dealloc(fl_damage_alternate_mem)
