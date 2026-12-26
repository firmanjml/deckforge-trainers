[ENABLE]
aobscanmodule(dlb_beast_duration_runtime_site,gamedll_ph_x64_rwdi.dll,48 8B CF F3 41 0F 59 C8 E8 ?? ?? ?? ?? EB ?? ?? ?? 80 ?? ?? 00)
assert(dlb_beast_duration_runtime_site,48 8B CF F3 41 0F 59 C8)
alloc(dlb_beast_duration_runtime_mem,4096,dlb_beast_duration_runtime_site)
label(dlb_beast_duration_runtime_return)
label(dlb_beast_duration_runtime_saved)
label(dlb_beast_minimum)

dlb_beast_duration_runtime_mem:
movss xmm8,[dlb_beast_minimum]
  mov rcx,rdi
  mulss xmm1,xmm8
  jmp dlb_beast_duration_runtime_return

dlb_beast_duration_runtime_saved:
  readmem(dlb_beast_duration_runtime_site,8)

align 4
dlb_beast_minimum:
  dd (float)0.00001

dlb_beast_duration_runtime_site:
  jmp dlb_beast_duration_runtime_mem
  nop 3
dlb_beast_duration_runtime_return:
registersymbol(dlb_beast_duration_runtime_site)
registersymbol(dlb_beast_duration_runtime_saved)

[DISABLE]
dlb_beast_duration_runtime_site:
  readmem(dlb_beast_duration_runtime_saved,8)
unregistersymbol(dlb_beast_duration_runtime_saved)
unregistersymbol(dlb_beast_duration_runtime_site)
dealloc(dlb_beast_duration_runtime_mem)
