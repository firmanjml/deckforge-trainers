[ENABLE]
aobscanmodule(dl2_daytime_runtime_scan,gamedll_ph_x64_rwdi.dll,F3 0F 5E ?? F3 0F 58 43 64 F3 0F 11 43 64)
aobscanregion(dl2_daytime_runtime_site,dl2_daytime_runtime_scan+0x4,dl2_daytime_runtime_scan+0x8,F3 0F 58 43 64)
assert(dl2_daytime_runtime_site,F3 0F 58 43 64)
alloc(dl2_daytime_runtime_mem,4096,dl2_daytime_runtime_site)
label(dl2_daytime_runtime_advance)
label(dl2_daytime_runtime_done)
label(dl2_daytime_runtime_freeze)
label(dl2_daytime_runtime_add_hour)
label(dl2_daytime_runtime_one_hour)
label(dl2_daytime_runtime_saved)
label(dl2_daytime_runtime_return)

dl2_daytime_runtime_mem:
pushfq
  cmp dword ptr [dl2_daytime_runtime_freeze],1
  jne dl2_daytime_runtime_advance
  xorps xmm0,xmm0
dl2_daytime_runtime_advance:
  cmp dword ptr [dl2_daytime_runtime_add_hour],1
  jne dl2_daytime_runtime_done
  mov dword ptr [dl2_daytime_runtime_add_hour],0
  movss xmm0,[dl2_daytime_runtime_one_hour]
dl2_daytime_runtime_done:
  popfq
  readmem(dl2_daytime_runtime_site,5)
  jmp dl2_daytime_runtime_return

align 8
dl2_daytime_runtime_freeze:
  dd 0
dl2_daytime_runtime_add_hour:
  dd 0
dl2_daytime_runtime_one_hour:
  dd (float)0.041666667
dl2_daytime_runtime_saved:
  readmem(dl2_daytime_runtime_site,5)

dl2_daytime_runtime_site:
  jmp dl2_daytime_runtime_mem
dl2_daytime_runtime_return:

registersymbol(dl2_daytime_runtime_site)
registersymbol(dl2_daytime_runtime_saved)
registersymbol(dl2_daytime_runtime_freeze)
registersymbol(dl2_daytime_runtime_add_hour)

[DISABLE]
dl2_daytime_runtime_site:
  readmem(dl2_daytime_runtime_saved,5)
unregistersymbol(dl2_daytime_runtime_add_hour)
unregistersymbol(dl2_daytime_runtime_freeze)
unregistersymbol(dl2_daytime_runtime_saved)
unregistersymbol(dl2_daytime_runtime_site)
dealloc(dl2_daytime_runtime_mem)
