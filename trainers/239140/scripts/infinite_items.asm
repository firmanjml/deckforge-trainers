[ENABLE]
aobscanmodule(dl1_infinite_items_site,gamedll_x64_rwdi.dll,83 39 01 4C 8B EA)
assert(dl1_infinite_items_site,83 39 01 4C 8B EA)
alloc(dl1_infinite_items_mem,0x1000,dl1_infinite_items_site)
label(dl1_infinite_items_return)

dl1_infinite_items_mem:
  cmp dword ptr [rcx],#99
  jge @f
  mov dword ptr [rcx],#99
@@:
  cmp dword ptr [rcx],0x1
  mov r13,rdx
  jmp dl1_infinite_items_return

dl1_infinite_items_site:
  jmp dl1_infinite_items_mem
  nop 0x1
dl1_infinite_items_return:

registersymbol(dl1_infinite_items_site)

[DISABLE]
dl1_infinite_items_site:
  db 83 39 01 4C 8B EA

unregistersymbol(dl1_infinite_items_site)
dealloc(dl1_infinite_items_mem)
