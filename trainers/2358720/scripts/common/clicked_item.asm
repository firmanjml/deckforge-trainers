[ENABLE]
aobscanmodule(bmw_clicked_item_site,b1-Win64-Shipping.exe,48 63 40 18 41 89 46 18 ?? 8B ?? ?? ?? 00 00 ?? 8B)
assert(bmw_clicked_item_site,48 63 40 18 41 89 46 18)
alloc(bmw_clicked_item_mem,0x1000,bmw_clicked_item_site)
label(bmw_clicked_item_code)
label(bmw_clicked_item_return)
label(bmw_clicked_item_saved)
label(bmw_clicked_item_amount)

bmw_clicked_item_mem:
  push rdx
  mov edx,[bmw_clicked_item_amount]
  test edx,edx
  jle bmw_clicked_item_code
  cmp dword ptr [rax+0x18],0
  je bmw_clicked_item_code
  mov dword ptr [bmw_clicked_item_amount],0
  mov [rax+0x1C],edx

bmw_clicked_item_code:
  pop rdx
  readmem(bmw_clicked_item_site,8)
  jmp bmw_clicked_item_return

bmw_clicked_item_saved:
  readmem(bmw_clicked_item_site,8)

align 0x10
bmw_clicked_item_amount:
  dd 0

bmw_clicked_item_site:
  jmp bmw_clicked_item_mem
  nop 0x3
bmw_clicked_item_return:

registersymbol(bmw_clicked_item_site)
registersymbol(bmw_clicked_item_saved)
registersymbol(bmw_clicked_item_amount)

[DISABLE]
bmw_clicked_item_site:
  readmem(bmw_clicked_item_saved,8)

unregistersymbol(bmw_clicked_item_amount)
unregistersymbol(bmw_clicked_item_saved)
unregistersymbol(bmw_clicked_item_site)
dealloc(bmw_clicked_item_mem)
