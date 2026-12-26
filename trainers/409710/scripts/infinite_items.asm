[ENABLE]
aobscanmodule(bs1_infinite_items_site,BioshockHD.exe,75 03 03 41 54 83 ?? 04 ?? 75 ?? ?? ?? ?? 5D C2 04 00)
assert(bs1_infinite_items_site,75 03 03 41 54)
alloc(bs1_infinite_items_mem,0x1000,bs1_infinite_items_site)
label(bs1_infinite_items_at_17)
label(bs1_infinite_items_at_26)
label(bs1_infinite_items_at_2d)
label(bs1_infinite_items_end)
label(bs1_infinite_items_return)

bs1_infinite_items_mem:
  jne bs1_infinite_items_end
  cmp dword ptr [ecx+0x54],1
  jle bs1_infinite_items_at_2d
  cmp dword ptr [ecx+0x54],9
  jg bs1_infinite_items_at_17
  mov dword ptr [ecx+0x54],9
  jmp bs1_infinite_items_at_2d

bs1_infinite_items_at_17:
  cmp dword ptr [ecx+0x54],0x63
  jg bs1_infinite_items_at_26
  mov dword ptr [ecx+0x54],0x63
  jmp bs1_infinite_items_at_2d

bs1_infinite_items_at_26:
  mov dword ptr [ecx+0x54],0x3e7

bs1_infinite_items_at_2d:
  add eax,dword ptr [ecx+0x54]

bs1_infinite_items_end:
  jmp bs1_infinite_items_return

bs1_infinite_items_site:
  jmp bs1_infinite_items_mem
bs1_infinite_items_return:

registersymbol(bs1_infinite_items_site)

[DISABLE]
bs1_infinite_items_site:
  db 75 03 03 41 54

unregistersymbol(bs1_infinite_items_site)
dealloc(bs1_infinite_items_mem)
