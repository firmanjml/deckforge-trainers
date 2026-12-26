[ENABLE]
aobscanmodule(cd_damage_scan,CrimsonDesert.exe,49 8B 77 38 44 8B 24 88 48 8D 4C 24 ?? 4A 8B 1C E3)
aobscanregion(cd_damage_site,cd_damage_scan+0x4,cd_damage_scan+0x10,44 8B 24 88 48 8D 4C 24 ?? 4A 8B 1C E3)
assert(cd_damage_site,44 8B 24 88 48 8D 4C 24 ?? 4A 8B 1C E3)
alloc(cd_damage_mem,0x1000,cd_damage_site)
label(cd_damage_code)
label(cd_damage_return)
label(cd_damage_saved)
label(cd_damage_kills)
label(cd_damage_index)

cd_damage_mem:
  push rdx
  mov edx,ecx
  mov r12d,[rax+rcx*4]
  mov rbx,[rbx+r12*8]
  cmp edx,[cd_damage_index]
  jne cd_damage_code
  cmp dword ptr [cd_damage_kills],1
  jne cd_damage_code
  mov rdx,[cd_player_component]
  cmp [r15],rdx
  jne cd_damage_code
  mov rbx,0x3B9ACA00 // 1000000000

cd_damage_code:
  pop rdx
  db 48 8D 4C 24 // lea rcx,[rsp+local offset]
  readmem(cd_damage_site+0x8,1)
  jmp cd_damage_return

cd_damage_saved:
  readmem(cd_damage_site,13)

align 0x10
cd_damage_kills:
  dd 0

cd_damage_index:
  dd 4

cd_damage_site:
  jmp cd_damage_mem
  nop 0x8
cd_damage_return:

registersymbol(cd_damage_site)
registersymbol(cd_damage_saved)
registersymbol(cd_damage_kills)
registersymbol(cd_damage_index)

[DISABLE]
cd_damage_site:
  readmem(cd_damage_saved,13)

unregistersymbol(cd_damage_index)
unregistersymbol(cd_damage_kills)
unregistersymbol(cd_damage_saved)
unregistersymbol(cd_damage_site)
dealloc(cd_damage_mem)
