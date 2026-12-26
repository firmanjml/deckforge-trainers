[ENABLE]
aobscanmodule(cd_defense_site,CrimsonDesert.exe,8B 0C 88 ?? 8B 46 18 48 C1 E1 05 48 8B 0C 01)
assert(cd_defense_site,8B 0C 88 ?? 8B 46 18 48 C1 E1 05 48 8B 0C 01)
alloc(cd_defense_mem,0x1000,cd_defense_site)
label(cd_defense_older)
label(cd_defense_apply)
label(cd_defense_code)
label(cd_defense_return)
label(cd_defense_saved)
label(cd_defense_value)
label(cd_defense_index)

cd_defense_mem:
  push rbx
  push rdx
  mov ebx,ecx
  readmem(cd_defense_site,15)
  cmp dword ptr [cd_defense_value],0
  jle cd_defense_code
  mov rdx,cd_defense_saved
  cmp byte ptr [rdx+3],0x49 // older builds keep the owner in r14
  je cd_defense_older
  cmp ebx,5
  jne cd_defense_code
  mov rdx,[rsi]
  jmp cd_defense_apply

cd_defense_older:
  cmp ebx,[cd_defense_index]
  jne cd_defense_code
  mov rdx,[r14]

cd_defense_apply:
  cmp rdx,[cd_player_component]
  jne cd_defense_code
  mov ecx,[cd_defense_value]
  mov edx,0x3E8
  imul rcx,rdx

cd_defense_code:
  pop rdx
  pop rbx
  jmp cd_defense_return

cd_defense_saved:
  readmem(cd_defense_site,15)

align 0x10
cd_defense_value:
  dd 0

cd_defense_index:
  dd 5

cd_defense_site:
  jmp cd_defense_mem
  nop 0xa
cd_defense_return:

registersymbol(cd_defense_site)
registersymbol(cd_defense_saved)
registersymbol(cd_defense_value)
registersymbol(cd_defense_index)

[DISABLE]
cd_defense_site:
  readmem(cd_defense_saved,15)

unregistersymbol(cd_defense_index)
unregistersymbol(cd_defense_value)
unregistersymbol(cd_defense_saved)
unregistersymbol(cd_defense_site)
dealloc(cd_defense_mem)
