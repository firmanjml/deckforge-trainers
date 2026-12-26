[ENABLE]
aobscanmodule(dl1_infinite_ammo_site,gamedll_x64_rwdi.dll,48 03 C0 8B 5C C2 04 45)
assert(dl1_infinite_ammo_site,48 03 C0 8B 5C C2 04)
alloc(dl1_infinite_ammo_mem,0x1000,dl1_infinite_ammo_site)
label(dl1_infinite_ammo_return)

dl1_infinite_ammo_mem:
  add rax,rax
  mov ebx,#999
  mov [rdx+rax*8+0x4],ebx
  jmp dl1_infinite_ammo_return

dl1_infinite_ammo_site:
  jmp dl1_infinite_ammo_mem
  nop 0x2
dl1_infinite_ammo_return:

registersymbol(dl1_infinite_ammo_site)

[DISABLE]
dl1_infinite_ammo_site:
  db 48 03 C0 8B 5C C2 04

unregistersymbol(dl1_infinite_ammo_site)
dealloc(dl1_infinite_ammo_mem)
