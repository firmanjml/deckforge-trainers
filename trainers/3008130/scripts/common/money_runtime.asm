[ENABLE]
aobscanmodule(dlb_money_runtime_context,gamedll_ph_x64_rwdi.dll,0F 29 ?? ?? E8 ?? ?? ?? ?? 48 8D 55 ?? 89 45 ?? ?? 8B ?? E8 ?? ?? ?? ?? ?? 8B ?? ?? ?? 00 00 ?? 8D)
aobscanregion(dlb_money_runtime_site,dlb_money_runtime_context+0x9,dlb_money_runtime_context+0xF,48 8D 55 ?? 89 45 ??)
assert(dlb_money_runtime_site,48 8D 55 ?? 89 45 ??)
alloc(dlb_money_runtime_mem,4096,dlb_money_runtime_site)
label(dlb_money_runtime_return)
label(dlb_money_runtime_saved)
label(dlb_money_runtime_done)
label(dlb_money)

dlb_money_runtime_mem:
pushfq
  test eax,eax
  jle dlb_money_runtime_done
  cmp dword ptr [dlb_money],0
  jle dlb_money_runtime_done
  push rdx
  mov edx,[dlb_money]
  mov [rcx+0x38],edx
  pop rdx
  mov dword ptr [dlb_money],0
dlb_money_runtime_done:
  popfq
  readmem(dlb_money_runtime_site,7)
  jmp dlb_money_runtime_return

dlb_money_runtime_saved:
  readmem(dlb_money_runtime_site,7)

align 4
dlb_money:
  dd 0

dlb_money_runtime_site:
  jmp dlb_money_runtime_mem
  nop 2
dlb_money_runtime_return:
registersymbol(dlb_money_runtime_site)
registersymbol(dlb_money_runtime_saved)
registersymbol(dlb_money)

[DISABLE]
dlb_money_runtime_site:
  readmem(dlb_money_runtime_saved,7)
unregistersymbol(dlb_money)
unregistersymbol(dlb_money_runtime_saved)
unregistersymbol(dlb_money_runtime_site)
dealloc(dlb_money_runtime_mem)
