[ENABLE]
aobscanmodule(dl1_infinite_lockpick_durability_site,gamedll_x64_rwdi.dll,F3 0F 10 B0 28 01 00 00)
assert(dl1_infinite_lockpick_durability_site,F3 0F 10 B0 28 01 00 00)
alloc(dl1_infinite_lockpick_durability_mem,0x1000,dl1_infinite_lockpick_durability_site)
label(dl1_infinite_lockpick_durability_return)

dl1_infinite_lockpick_durability_mem:
  mov dword ptr [rax+0x128],0x3F800000 // 1.0
  movss xmm6,[rax+0x128]
  jmp dl1_infinite_lockpick_durability_return

dl1_infinite_lockpick_durability_site:
  jmp dl1_infinite_lockpick_durability_mem
  nop 0x3
dl1_infinite_lockpick_durability_return:

registersymbol(dl1_infinite_lockpick_durability_site)

[DISABLE]
dl1_infinite_lockpick_durability_site:
  db F3 0F 10 B0 28 01 00 00

unregistersymbol(dl1_infinite_lockpick_durability_site)
dealloc(dl1_infinite_lockpick_durability_mem)
