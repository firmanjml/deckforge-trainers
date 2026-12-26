[ENABLE]
aobscanmodule(di_infinite_flashlight_site,gamedll_x64_rwdi.dll,F3 0F 10 40 68 F3 0F 5E 40 64 0F 2F 05 ?? ?? ?? ?? 0F 83)
assert(di_infinite_flashlight_site,F3 0F 10 40 68)
alloc(di_infinite_flashlight_mem,0x1000,di_infinite_flashlight_site)
label(di_infinite_flashlight_return)

di_infinite_flashlight_mem:
  movss xmm0,dword ptr [rax+0x64]
  movss dword ptr [rax+0x68],xmm0
  jmp di_infinite_flashlight_return

di_infinite_flashlight_site:
  jmp di_infinite_flashlight_mem
di_infinite_flashlight_return:

registersymbol(di_infinite_flashlight_site)

[DISABLE]
di_infinite_flashlight_site:
  db F3 0F 10 40 68

unregistersymbol(di_infinite_flashlight_site)
dealloc(di_infinite_flashlight_mem)
