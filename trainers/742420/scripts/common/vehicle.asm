[ENABLE]
aobscanmodule(sr_vehicle_site,SaintsRow_DX12.exe,44 8B 41 08 41 83 E0 0F F3 0F 10 46 ?? F3 0F 11)
assert(sr_vehicle_site,44 8B 41 08 41 83 E0 0F)
alloc(sr_vehicle_mem,0x1000,sr_vehicle_site)
label(sr_vehicle_return)
label(sr_vehicle)

sr_vehicle_mem:
  mov qword ptr [sr_vehicle],rsi
  mov r8d,dword ptr [rcx+8]
  and r8d,0xf
  jmp sr_vehicle_return

align 0x10
sr_vehicle:
  dq 0

sr_vehicle_site:
  jmp sr_vehicle_mem
  nop 0x3
sr_vehicle_return:

registersymbol(sr_vehicle_site)
registersymbol(sr_vehicle)

[DISABLE]
sr_vehicle_site:
  db 44 8B 41 08 41 83 E0 0F

unregistersymbol(sr_vehicle)
unregistersymbol(sr_vehicle_site)
dealloc(sr_vehicle_mem)
