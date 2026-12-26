[ENABLE]
aobscanmodule(dl1_experience_site,gamedll_x64_rwdi.dll,48 8B 42 40 8B 88 A8 00 00 00 89 4B)
assert(dl1_experience_site,48 8B 42 40 8B 88 A8 00 00 00)
alloc(dl1_experience_mem,0x1000,dl1_experience_site)
label(dl1_experience_return)
label(dl1_survivor_xp)
label(dl1_agility_xp)
label(dl1_power_xp)
label(dl1_legend_xp)

dl1_experience_mem:
  mov rax,[rdx+0x40]
  mov ecx,#999999999
  cmp dword ptr [dl1_survivor_xp],0x1
  jne @f
  mov [rax+0x68],ecx
@@:
  cmp dword ptr [dl1_agility_xp],0x1
  jne @f
  mov [rax+0x28],ecx
@@:
  cmp dword ptr [dl1_power_xp],0x1
  jne @f
  mov [rax+0x48],ecx
@@:
  cmp dword ptr [dl1_legend_xp],0x1
  jne @f
  mov [rax+0xA8],ecx
@@:
  mov ecx,[rax+0xA8]
  jmp dl1_experience_return

align 0x10
dl1_survivor_xp:
  dd 0

dl1_agility_xp:
  dd 0

dl1_power_xp:
  dd 0

dl1_legend_xp:
  dd 0

dl1_experience_site:
  jmp dl1_experience_mem
  nop 0x5
dl1_experience_return:

registersymbol(dl1_experience_site)
registersymbol(dl1_survivor_xp)
registersymbol(dl1_agility_xp)
registersymbol(dl1_power_xp)
registersymbol(dl1_legend_xp)

[DISABLE]
dl1_experience_site:
  db 48 8B 42 40 8B 88 A8 00 00 00

unregistersymbol(dl1_legend_xp)
unregistersymbol(dl1_power_xp)
unregistersymbol(dl1_agility_xp)
unregistersymbol(dl1_survivor_xp)
unregistersymbol(dl1_experience_site)
dealloc(dl1_experience_mem)
