[ENABLE]
aobscanmodule(di_infinite_items_site,gamedll_x64_rwdi.dll,83 CE FF 83 39 01 0F 29)
assert(di_infinite_items_site,83 CE FF 83 39 01)
alloc(di_infinite_items_mem,0x1000,di_infinite_items_site)
label(di_infinite_items_at_12)
label(di_infinite_items_return)

di_infinite_items_mem:
  or esi,0xffffffff
  cmp dword ptr [rcx+4],0xbf800000
  jne di_infinite_items_at_12
  mov dword ptr [rcx],0x63

di_infinite_items_at_12:
  cmp dword ptr [rcx],1
  jmp di_infinite_items_return

di_infinite_items_site:
  jmp di_infinite_items_mem
  nop 0x1
di_infinite_items_return:

registersymbol(di_infinite_items_site)

[DISABLE]
di_infinite_items_site:
  db 83 CE FF 83 39 01

unregistersymbol(di_infinite_items_site)
dealloc(di_infinite_items_mem)
