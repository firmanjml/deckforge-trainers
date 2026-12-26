[ENABLE]
aobscanmodule(dl2_money_runtime_site,gamedll_ph_x64_rwdi.dll,39 87 ?? ?? 00 00 74 ?? 89 ?? ?? ?? 00 00 ?? B8 00 00 01 00 48 8B ?? ?? ?? ?? 48 8B ?? ?? ?? ?? ?? FF 90 ?? ?? 00 00 BA 02 00 00 00 ?? ?? ?? E8)
assert(dl2_money_runtime_site,39 87 ?? ?? 00 00)
alloc(dl2_money_runtime_mem,4096,dl2_money_runtime_site)
label(dl2_money_runtime_done)
label(dl2_money_runtime_request)
label(dl2_money_runtime_saved)
label(dl2_money_runtime_return)

dl2_money_runtime_mem:
push rdx
  mov edx,[dl2_money_runtime_request]
  cmp edx,0
  jle dl2_money_runtime_done
  mov dword ptr [dl2_money_runtime_request],0
  mov [rcx+0x38],edx
  mov eax,edx
dl2_money_runtime_done:
  pop rdx
  readmem(dl2_money_runtime_site,6)
  jmp dl2_money_runtime_return

align 8
dl2_money_runtime_request:
  dd 0
dl2_money_runtime_saved:
  readmem(dl2_money_runtime_site,6)

dl2_money_runtime_site:
  jmp dl2_money_runtime_mem
  nop 1
dl2_money_runtime_return:

registersymbol(dl2_money_runtime_site)
registersymbol(dl2_money_runtime_saved)
registersymbol(dl2_money_runtime_request)

[DISABLE]
dl2_money_runtime_site:
  readmem(dl2_money_runtime_saved,6)
unregistersymbol(dl2_money_runtime_request)
unregistersymbol(dl2_money_runtime_saved)
unregistersymbol(dl2_money_runtime_site)
dealloc(dl2_money_runtime_mem)
