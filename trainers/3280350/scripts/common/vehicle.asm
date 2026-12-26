[ENABLE]
aobscanmodule(ds2_vehicle_health_code,DS2.exe,C5 ?? 2F ?? ?? ?? 00 00 72 ?? ?? ?? ?? ?? ?? ?? FF ?? ?? ?? 00 00 C5 ?? 2F ?? ?? ?? 00 00 72 ?? C7 ?? ?? ?? 00 00)
aobscanmodule(ds2_vehicle_site,DS2.exe,C4 C1 7A 10 88 ?? ?? 00 00 C5 ?? 5E ?? C5 ?? 10 ?? ?? 08 C5 ?? 2E)
assert(ds2_vehicle_site,C4 C1 7A 10 88 ?? ?? 00 00)
alloc(ds2_vehicle_mem,0x1000,ds2_vehicle_site)
label(ds2_vehicle_durability_skip)
label(ds2_vehicle_code)
label(ds2_vehicle_return)
label(ds2_vehicle_saved)
label(ds2_vehicle_durability)
label(ds2_vehicle_battery)

ds2_vehicle_mem:
  push rdx
  cmp dword ptr [ds2_vehicle_durability],1
  jne ds2_vehicle_durability_skip
  db 49 8D 90 // lea rdx,[r8+durability offset]
  readmem(ds2_vehicle_health_code+0x4,4)
  movss xmm1,dword ptr [rdx+4]
  movss dword ptr [rdx],xmm1

ds2_vehicle_durability_skip:
  cmp dword ptr [ds2_vehicle_battery],1
  jne ds2_vehicle_code
  db 49 8D 90 // lea rdx,[r8+battery offset]
  readmem(ds2_vehicle_site+0x5,4)
  movss xmm1,dword ptr [rdx+4]
  movss dword ptr [rdx],xmm1

ds2_vehicle_code:
  pop rdx
  readmem(ds2_vehicle_site,9)
  jmp ds2_vehicle_return

ds2_vehicle_saved:
  readmem(ds2_vehicle_site,9)

align 0x10
ds2_vehicle_durability:
  dd 0

ds2_vehicle_battery:
  dd 0

ds2_vehicle_site:
  jmp ds2_vehicle_mem
  nop 0x4
ds2_vehicle_return:

registersymbol(ds2_vehicle_site)
registersymbol(ds2_vehicle_saved)
registersymbol(ds2_vehicle_durability)
registersymbol(ds2_vehicle_battery)

[DISABLE]
ds2_vehicle_site:
  readmem(ds2_vehicle_saved,9)

unregistersymbol(ds2_vehicle_battery)
unregistersymbol(ds2_vehicle_durability)
unregistersymbol(ds2_vehicle_saved)
unregistersymbol(ds2_vehicle_site)
dealloc(ds2_vehicle_mem)
