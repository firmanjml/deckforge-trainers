[ENABLE]
aobscanmodule(dir_infinite_items_site,gamedll_x64_rwdi.dll,83 CE FF 83 39 01 0F 29)
assert(dir_infinite_items_site,83 CE FF 83 39 01)
alloc(dir_infinite_items_mem,0x1000,dir_infinite_items_site)
label(dir_infinite_items_at_12)
label(dir_infinite_items_return)

dir_infinite_items_mem:
  or esi,0xffffffff
  cmp dword ptr [rcx+4],0xbf800000
  jne dir_infinite_items_at_12
  mov dword ptr [rcx],0x63

dir_infinite_items_at_12:
  cmp dword ptr [rcx],1
  jmp dir_infinite_items_return

dir_infinite_items_site:
  jmp dir_infinite_items_mem
  nop 0x1
dir_infinite_items_return:

registersymbol(dir_infinite_items_site)

[DISABLE]
dir_infinite_items_site:
  db 83 CE FF 83 39 01

unregistersymbol(dir_infinite_items_site)
dealloc(dir_infinite_items_mem)
