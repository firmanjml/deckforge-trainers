[ENABLE]
aobscanmodule(dl1_infinite_lockpicks_site,gamedll_x64_rwdi.dll,48 8B 03 03 70 40)
assert(dl1_infinite_lockpicks_site,48 8B 03 03 70 40)
alloc(dl1_infinite_lockpicks_mem,0x1000,dl1_infinite_lockpicks_site)
label(dl1_infinite_lockpicks_return)

dl1_infinite_lockpicks_mem:
  mov rax,[rbx]
  mov dword ptr [rax+0x40],#99
  add esi,[rax+0x40]
  jmp dl1_infinite_lockpicks_return

dl1_infinite_lockpicks_site:
  jmp dl1_infinite_lockpicks_mem
  nop 0x1
dl1_infinite_lockpicks_return:

registersymbol(dl1_infinite_lockpicks_site)

[DISABLE]
dl1_infinite_lockpicks_site:
  db 48 8B 03 03 70 40

unregistersymbol(dl1_infinite_lockpicks_site)
dealloc(dl1_infinite_lockpicks_mem)
