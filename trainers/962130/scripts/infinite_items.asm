[ENABLE]
aobscanmodule(grd_infinite_items_site,Maine-Win64-Shipping.exe,49 8B CF 41 3B C5 0F 8F ?? ?? 00 00 ?? 89 ?? 24)
assert(grd_infinite_items_site,49 8B CF 41 3B C5)
alloc(grd_infinite_items_mem,0x1000,grd_infinite_items_site)
label(grd_infinite_items_return)

grd_infinite_items_mem:
  mov r13d,0xffffd8f1
  mov rcx,r15
  cmp eax,r13d
  jmp grd_infinite_items_return

grd_infinite_items_site:
  jmp grd_infinite_items_mem
  nop 0x1
grd_infinite_items_return:

registersymbol(grd_infinite_items_site)

[DISABLE]
grd_infinite_items_site:
  db 49 8B CF 41 3B C5

unregistersymbol(grd_infinite_items_site)
dealloc(grd_infinite_items_mem)
