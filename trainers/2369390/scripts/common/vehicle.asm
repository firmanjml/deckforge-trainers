[ENABLE]
aobscanmodule(fc6_vehicle_site,FC_m64d3d12.dll,F3 48 0F 2C D0 B9 ?? ?? 00 00 E8 ?? ?? ?? ?? ?? 8B ?? ?? ?? ?? FF 90 ?? ?? 00 00 F3 48 0F 2C ?? B9)
assert(fc6_vehicle_site,F3 48 0F 2C D0)
alloc(fc6_vehicle_mem,0x1000,fc6_vehicle_site)
label(fc6_vehicle_return)
label(fc6_vehicle)

fc6_vehicle_mem:
  mov rdx,rax
  mov qword ptr [fc6_vehicle],rdx
  cvttss2si rdx,xmm0
  jmp fc6_vehicle_return

align 0x10
fc6_vehicle:
  dq 0

fc6_vehicle_site:
  jmp fc6_vehicle_mem
fc6_vehicle_return:

registersymbol(fc6_vehicle_site)
registersymbol(fc6_vehicle)

[DISABLE]
fc6_vehicle_site:
  db F3 48 0F 2C D0

unregistersymbol(fc6_vehicle)
unregistersymbol(fc6_vehicle_site)
dealloc(fc6_vehicle_mem)
