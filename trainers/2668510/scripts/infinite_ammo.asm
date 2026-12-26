[ENABLE]
aobscanmodule(rdr_infinite_ammo_site,RDR.exe,F3 0F 10 04 88 0F 2F C6 72 ?? F3 0F 5C ?? F3 0F 11 ?? ?? F3 0F 58 ?? ?? ?? 00 00)
assert(rdr_infinite_ammo_site,F3 0F 10 04 88)
alloc(rdr_infinite_ammo_mem,0x1000,rdr_infinite_ammo_site)
label(rdr_infinite_ammo_return)
label(rdr_infinite_ammo_saved)
label(rdr_ammo_amount)

rdr_infinite_ammo_mem:
  movss xmm0,dword ptr [rdr_ammo_amount]
  addss xmm0,xmm6
  movss dword ptr [rax+rcx*4],xmm0
  jmp rdr_infinite_ammo_return

rdr_infinite_ammo_saved:
  readmem(rdr_infinite_ammo_site,5)

align 0x10
rdr_ammo_amount:
  dd 0x4479C000

rdr_infinite_ammo_site:
  jmp rdr_infinite_ammo_mem
rdr_infinite_ammo_return:

registersymbol(rdr_infinite_ammo_site)
registersymbol(rdr_infinite_ammo_saved)

[DISABLE]
rdr_infinite_ammo_site:
  readmem(rdr_infinite_ammo_saved,5)

unregistersymbol(rdr_infinite_ammo_saved)
unregistersymbol(rdr_infinite_ammo_site)
dealloc(rdr_infinite_ammo_mem)
