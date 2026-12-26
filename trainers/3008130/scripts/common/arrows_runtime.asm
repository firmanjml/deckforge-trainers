[ENABLE]
aobscanmodule(dlb_arrows_runtime_site,gamedll_ph_x64_rwdi.dll,F3 0F 10 B0 ?? ?? 00 00 F3 0F 58 ?? ?? ?? ?? 00 ?? 0F 2F)
assert(dlb_arrows_runtime_site,F3 0F 10 B0 ?? ?? 00 00)
alloc(dlb_arrows_runtime_mem,4096,dlb_arrows_runtime_site)
label(dlb_arrows_runtime_return)
label(dlb_arrows_runtime_saved)
label(dlb_arrow_maximum)

dlb_arrows_runtime_mem:
movss xmm6,[dlb_arrow_maximum]
  jmp dlb_arrows_runtime_return

dlb_arrows_runtime_saved:
  readmem(dlb_arrows_runtime_site,8)

align 4
dlb_arrow_maximum:
  dd (float)999999.0

dlb_arrows_runtime_site:
  jmp dlb_arrows_runtime_mem
  nop 3
dlb_arrows_runtime_return:
registersymbol(dlb_arrows_runtime_site)
registersymbol(dlb_arrows_runtime_saved)

[DISABLE]
dlb_arrows_runtime_site:
  readmem(dlb_arrows_runtime_saved,8)
unregistersymbol(dlb_arrows_runtime_saved)
unregistersymbol(dlb_arrows_runtime_site)
dealloc(dlb_arrows_runtime_mem)
