[ENABLE]
aobscanmodule(cd_damage_alternate_2_scan,CrimsonDesert.exe,49 8B 77 ?? ?? ?? ?? 44 8B 24 88 48 8B 0D ?? ?? ?? ?? 4A 8B 1C E3)
aobscanregion(cd_damage_alternate_2_site,cd_damage_alternate_2_scan+0x4,cd_damage_alternate_2_scan+0xA,?? ?? ?? 44 8B 24 88)
assert(cd_damage_alternate_2_site,?? ?? ?? 44 8B 24 88)
alloc(cd_damage_alternate_2_mem,0x1000,cd_damage_alternate_2_site)
label(cd_damage_alternate_2_skip)
label(cd_damage_alternate_2_code)
label(cd_damage_alternate_2_return)
label(cd_damage_alternate_2_saved)
label(cd_lethal_damage)
label(cd_damage_alternate_2_kills)

cd_damage_alternate_2_mem:
  readmem(cd_damage_alternate_2_site,7)
  cmp dword ptr [cd_damage_alternate_2_kills],1
  jne cd_damage_alternate_2_code
  cmp ecx,4
  jne cd_damage_alternate_2_code
  push rdx
  mov rdx,[cd_player_component]
  cmp [r15],rdx
  jne cd_damage_alternate_2_skip
  mov rdx,r12
  shl rdx,3
  mov rbx,cd_lethal_damage
  sub rbx,rdx

cd_damage_alternate_2_skip:
  pop rdx

cd_damage_alternate_2_code:
  jmp cd_damage_alternate_2_return

cd_damage_alternate_2_saved:
  readmem(cd_damage_alternate_2_site,7)

align 0x10
cd_lethal_damage:
  dq 0x3B9ACA00

cd_damage_alternate_2_kills:
  dd 0

cd_damage_alternate_2_site:
  jmp cd_damage_alternate_2_mem
  nop 0x2
cd_damage_alternate_2_return:

registersymbol(cd_damage_alternate_2_site)
registersymbol(cd_damage_alternate_2_saved)
registersymbol(cd_damage_alternate_2_kills)

[DISABLE]
cd_damage_alternate_2_site:
  readmem(cd_damage_alternate_2_saved,7)

unregistersymbol(cd_damage_alternate_2_kills)
unregistersymbol(cd_damage_alternate_2_saved)
unregistersymbol(cd_damage_alternate_2_site)
dealloc(cd_damage_alternate_2_mem)
