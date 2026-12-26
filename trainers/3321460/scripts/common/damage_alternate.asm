[ENABLE]
aobscanmodule(cd_damage_alternate_scan,CrimsonDesert.exe,49 8B 77 38 44 8B 24 88 4A 8B 1C E3)
aobscanregion(cd_damage_alternate_site,cd_damage_alternate_scan+0x4,cd_damage_alternate_scan+0xB,44 8B 24 88 4A 8B 1C E3)
assert(cd_damage_alternate_site,44 8B 24 88 4A 8B 1C E3)
alloc(cd_damage_alternate_mem,0x1000,cd_damage_alternate_site)
label(cd_damage_alternate_code)
label(cd_damage_alternate_return)
label(cd_damage_alternate_saved)
label(cd_damage_alternate_kills)

cd_damage_alternate_mem:
  push rdx
  mov edx,ecx
  mov r12d,[rax+rcx*4]
  mov rbx,[rbx+r12*8]
  cmp edx,4
  jne cd_damage_alternate_code
  cmp dword ptr [cd_damage_alternate_kills],1
  jne cd_damage_alternate_code
  mov rdx,[cd_player_component]
  cmp [r15],rdx
  jne cd_damage_alternate_code
  mov rbx,0x3B9ACA00 // 1000000000

cd_damage_alternate_code:
  pop rdx
  jmp cd_damage_alternate_return

cd_damage_alternate_saved:
  readmem(cd_damage_alternate_site,8)

align 0x10
cd_damage_alternate_kills:
  dd 0

cd_damage_alternate_site:
  jmp cd_damage_alternate_mem
  nop 0x3
cd_damage_alternate_return:

registersymbol(cd_damage_alternate_site)
registersymbol(cd_damage_alternate_saved)
registersymbol(cd_damage_alternate_kills)

[DISABLE]
cd_damage_alternate_site:
  readmem(cd_damage_alternate_saved,8)

unregistersymbol(cd_damage_alternate_kills)
unregistersymbol(cd_damage_alternate_saved)
unregistersymbol(cd_damage_alternate_site)
dealloc(cd_damage_alternate_mem)
