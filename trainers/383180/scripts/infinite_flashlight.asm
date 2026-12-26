[ENABLE]
aobscanmodule(dir_infinite_flashlight_site,gamedll_x64_rwdi.dll,F3 0F 10 40 68 F3 0F 5E 40 64 0F 2F 05 ?? ?? ?? ?? 0F 83)
assert(dir_infinite_flashlight_site,F3 0F 10 40 68)
alloc(dir_infinite_flashlight_mem,0x1000,dir_infinite_flashlight_site)
label(dir_infinite_flashlight_return)

dir_infinite_flashlight_mem:
  movss xmm0,dword ptr [rax+0x64]
  movss dword ptr [rax+0x68],xmm0
  jmp dir_infinite_flashlight_return

dir_infinite_flashlight_site:
  jmp dir_infinite_flashlight_mem
dir_infinite_flashlight_return:

registersymbol(dir_infinite_flashlight_site)

[DISABLE]
dir_infinite_flashlight_site:
  db F3 0F 10 40 68

unregistersymbol(dir_infinite_flashlight_site)
dealloc(dir_infinite_flashlight_mem)
