[ENABLE]
aobscanmodule(dl1_infinite_battery_site,gamedll_x64_rwdi.dll,8B 48 50 89 4B 08)
assert(dl1_infinite_battery_site,8B 48 50 89 4B 08)
alloc(dl1_infinite_battery_mem,0x1000,dl1_infinite_battery_site)
label(dl1_infinite_battery_return)

dl1_infinite_battery_mem:
  mov dword ptr [rax+0x50],0x3F800000 // 1.0
  mov ecx,[rax+0x50]
  mov [rbx+0x8],ecx
  jmp dl1_infinite_battery_return

dl1_infinite_battery_site:
  jmp dl1_infinite_battery_mem
  nop 0x1
dl1_infinite_battery_return:

registersymbol(dl1_infinite_battery_site)

[DISABLE]
dl1_infinite_battery_site:
  db 8B 48 50 89 4B 08

unregistersymbol(dl1_infinite_battery_site)
dealloc(dl1_infinite_battery_mem)
