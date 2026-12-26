[ENABLE]
aobscanmodule(bs2_infinite_items_site,Bioshock2HD.exe,75 03 03 41 54 83 ?? 04 ?? 75 ?? ?? ?? ?? C2 04 00)
assert(bs2_infinite_items_site,75 03 03 41 54)
alloc(bs2_infinite_items_mem,0x1000,bs2_infinite_items_site)
label(bs2_infinite_items_at_17)
label(bs2_infinite_items_at_26)
label(bs2_infinite_items_at_2d)
label(bs2_infinite_items_end)
label(bs2_infinite_items_return)

bs2_infinite_items_mem:
  jne bs2_infinite_items_end
  cmp dword ptr [ecx+0x54],1
  jle bs2_infinite_items_at_2d
  cmp dword ptr [ecx+0x54],9
  jg bs2_infinite_items_at_17
  mov dword ptr [ecx+0x54],9
  jmp bs2_infinite_items_at_2d

bs2_infinite_items_at_17:
  cmp dword ptr [ecx+0x54],0x63
  jg bs2_infinite_items_at_26
  mov dword ptr [ecx+0x54],0x63
  jmp bs2_infinite_items_at_2d

bs2_infinite_items_at_26:
  mov dword ptr [ecx+0x54],0x3e7

bs2_infinite_items_at_2d:
  add eax,dword ptr [ecx+0x54]

bs2_infinite_items_end:
  jmp bs2_infinite_items_return

bs2_infinite_items_site:
  jmp bs2_infinite_items_mem
bs2_infinite_items_return:

registersymbol(bs2_infinite_items_site)

[DISABLE]
bs2_infinite_items_site:
  db 75 03 03 41 54

unregistersymbol(bs2_infinite_items_site)
dealloc(bs2_infinite_items_mem)
