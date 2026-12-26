[ENABLE]
aobscanmodule(dl1_player_site,gamedll_x64_rwdi.dll,0F 2F 87 ?? ?? 00 00 76 ?? 89 9F ?? ?? 00 00 48)
assert(dl1_player_site,0F 2F 87 ?? ?? 00 00)
alloc(dl1_player_mem,0x1000,dl1_player_site)
aobscanmodule(dl1_health_write_site,gamedll_x64_rwdi.dll,F3 0F 11 83 ?? 09 00 00 ?? ?? ?? ?? ?? ?? 40 84 ?? 74 ?? 0F)
assert(dl1_health_write_site,F3 0F 11 83 ?? 09 00 00)
alloc(dl1_health_write_mem,0x1000,dl1_health_write_site)
label(dl1_player_return)
label(dl1_player_saved)
label(dl1_health_write_return)
label(dl1_health_write_code)
label(dl1_health_write_saved)
label(dl1_player_health)
label(dl1_infinite_health)

dl1_player_mem:
  push rbx
  db 48 8D 9F // lea rbx,[rdi+health]
  readmem(dl1_player_site+0x3,4)
  mov [dl1_player_health],rbx
  cmp dword ptr [dl1_infinite_health],0x1
  jne @f
  mov dword ptr [rbx],0x43480000 // health 200.0
  mov dword ptr [rbx+0x4],0x43480000 // maximum health 200.0
@@:
  comiss xmm0,[rbx]
  pop rbx
  jmp dl1_player_return

dl1_player_saved:
  readmem(dl1_player_site,7)

align 0x10
dl1_player_health:
  dq 0

dl1_infinite_health:
  dd 0

dl1_health_write_mem:
  push rax
  db 48 8D 83 // lea rax,[rbx+health]
  readmem(dl1_health_write_site+0x4,4)
  cmp rax,[dl1_player_health]
  jne dl1_health_write_code
  cmp dword ptr [dl1_infinite_health],0x0
  je dl1_health_write_code
  db F3 0F 10 83 // movss xmm0,[rbx+health]
  readmem(dl1_health_write_site+0x4,4)

dl1_health_write_code:
  pop rax
  db F3 0F 11 83 // movss [rbx+health],xmm0
  readmem(dl1_health_write_site+0x4,4)
  jmp dl1_health_write_return

dl1_health_write_saved:
  readmem(dl1_health_write_site,8)

dl1_player_site:
  jmp dl1_player_mem
  nop 0x2
dl1_player_return:

dl1_health_write_site:
  jmp dl1_health_write_mem
  nop 0x3
dl1_health_write_return:

registersymbol(dl1_player_site)
registersymbol(dl1_player_saved)
registersymbol(dl1_health_write_site)
registersymbol(dl1_health_write_saved)
registersymbol(dl1_player_health)
registersymbol(dl1_infinite_health)

[DISABLE]
dl1_player_site:
  readmem(dl1_player_saved,7)

dl1_health_write_site:
  readmem(dl1_health_write_saved,8)

unregistersymbol(dl1_infinite_health)
unregistersymbol(dl1_player_health)
unregistersymbol(dl1_health_write_saved)
unregistersymbol(dl1_health_write_site)
unregistersymbol(dl1_player_saved)
unregistersymbol(dl1_player_site)
dealloc(dl1_player_mem)
dealloc(dl1_health_write_mem)
