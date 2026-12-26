[ENABLE]
aobscanmodule(dlb_daytime_runtime_site,gamedll_ph_x64_rwdi.dll,F3 0F 58 73 5C F3 0F 11 73 5C F3 0F 10 ?? ?? ?? 8D)
assert(dlb_daytime_runtime_site,F3 0F 58 73 5C)
alloc(dlb_daytime_runtime_mem,4096,dlb_daytime_runtime_site)
label(dlb_daytime_runtime_return)
label(dlb_daytime_runtime_saved)
label(dlb_daytime_runtime_add_check)
label(dlb_daytime_runtime_done)
label(dlb_freeze_daytime)
label(dlb_daytime_add)
label(dlb_one_hour)

dlb_daytime_runtime_mem:
pushfq
  cmp dword ptr [dlb_freeze_daytime],1
  jne dlb_daytime_runtime_add_check
  xorps xmm6,xmm6
dlb_daytime_runtime_add_check:
  cmp dword ptr [dlb_daytime_add],1
  jne dlb_daytime_runtime_done
  mov dword ptr [dlb_daytime_add],0
  movss xmm6,[dlb_one_hour]
dlb_daytime_runtime_done:
  popfq
  addss xmm6,[rbx+0x5C]
  jmp dlb_daytime_runtime_return

dlb_daytime_runtime_saved:
  readmem(dlb_daytime_runtime_site,5)

align 4
dlb_freeze_daytime:
  dd 0
dlb_daytime_add:
  dd 0
dlb_one_hour:
  dd (float)0.041666667

dlb_daytime_runtime_site:
  jmp dlb_daytime_runtime_mem
dlb_daytime_runtime_return:
registersymbol(dlb_daytime_runtime_site)
registersymbol(dlb_daytime_runtime_saved)
registersymbol(dlb_freeze_daytime)
registersymbol(dlb_daytime_add)

[DISABLE]
dlb_daytime_runtime_site:
  readmem(dlb_daytime_runtime_saved,5)
unregistersymbol(dlb_daytime_add)
unregistersymbol(dlb_freeze_daytime)
unregistersymbol(dlb_daytime_runtime_saved)
unregistersymbol(dlb_daytime_runtime_site)
dealloc(dlb_daytime_runtime_mem)
