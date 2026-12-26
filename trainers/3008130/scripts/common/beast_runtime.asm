[ENABLE]
aobscanmodule(dlb_beast_runtime_context,gamedll_ph_x64_rwdi.dll,F3 0F 11 ?? ?? ?? 8B ?? ?? ?? 8B ?? FF ?? ?? ?? 00 00 F3 0F 10 80 ?? ?? 00 00 0F 2F 47 ?? 0F 87 ?? ?? 00 00)
aobscanregion(dlb_beast_runtime_site,dlb_beast_runtime_context+0x12,dlb_beast_runtime_context+0x19,F3 0F 10 80 ?? ?? 00 00)
assert(dlb_beast_runtime_site,F3 0F 10 80 ?? ?? 00 00)
alloc(dlb_beast_runtime_mem,4096,dlb_beast_runtime_site)
label(dlb_beast_runtime_return)
label(dlb_beast_runtime_saved)
label(dlb_beast_runtime_done)
label(dlb_enter_beast)

dlb_beast_runtime_mem:
readmem(dlb_beast_runtime_site,8)
  pushfq
  push rdx
  cmp dword ptr [dlb_enter_beast],1
  jne dlb_beast_runtime_done
  mov dword ptr [dlb_enter_beast],0
  movsx rdx,byte ptr [dlb_beast_runtime_site+0xB]
  movss [rdi+rdx],xmm0
dlb_beast_runtime_done:
  pop rdx
  popfq
  jmp dlb_beast_runtime_return

dlb_beast_runtime_saved:
  readmem(dlb_beast_runtime_site,8)

align 4
dlb_enter_beast:
  dd 0

dlb_beast_runtime_site:
  jmp dlb_beast_runtime_mem
  nop 3
dlb_beast_runtime_return:
registersymbol(dlb_beast_runtime_site)
registersymbol(dlb_beast_runtime_saved)
registersymbol(dlb_enter_beast)

[DISABLE]
dlb_beast_runtime_site:
  readmem(dlb_beast_runtime_saved,8)
unregistersymbol(dlb_enter_beast)
unregistersymbol(dlb_beast_runtime_saved)
unregistersymbol(dlb_beast_runtime_site)
dealloc(dlb_beast_runtime_mem)
