[ENABLE]
aobscanmodule(bsi_infinite_ammo_site,BioShockInfinite.exe,01 4D 08 8B 45 08 8B)
assert(bsi_infinite_ammo_site,01 4D 08 8B 45 08)
alloc(bsi_infinite_ammo_mem,0x1000,bsi_infinite_ammo_site)
label(bsi_infinite_ammo_at_7)
label(bsi_infinite_ammo_return)

bsi_infinite_ammo_mem:
  cmp ecx,0
  jge bsi_infinite_ammo_at_7
  xor ecx,ecx

bsi_infinite_ammo_at_7:
  add dword ptr [ebp+8],ecx
  mov eax,dword ptr [ebp+8]
  jmp bsi_infinite_ammo_return

bsi_infinite_ammo_site:
  jmp bsi_infinite_ammo_mem
  nop 0x1
bsi_infinite_ammo_return:

registersymbol(bsi_infinite_ammo_site)

[DISABLE]
bsi_infinite_ammo_site:
  db 01 4D 08 8B 45 08

unregistersymbol(bsi_infinite_ammo_site)
dealloc(bsi_infinite_ammo_mem)
