[ENABLE]
aobscanmodule(acbf_selected_item_site,ACBlackFlag.exe,41 80 7C 2C 0C 00 74 ?? ?? C6 ?? ?? ?? 00)
assert(acbf_selected_item_site,41 80 7C 2C 0C 00)
alloc(acbf_selected_item_mem,0x1000,acbf_selected_item_site)
label(acbf_selected_item_code)
label(acbf_selected_item_return)
label(acbf_selected_item_saved)
label(acbf_selected_item_amount)

acbf_selected_item_mem:
  push rdx
  mov edx,[acbf_selected_item_amount]
  test edx,edx
  jle acbf_selected_item_code
  cmp dword ptr [r12+rbp+0x10],1
  jle acbf_selected_item_code
  mov [r12+rbp+0x10],edx
  mov byte ptr [r12+rbp+0xC],1
  mov dword ptr [acbf_selected_item_amount],0

acbf_selected_item_code:
  pop rdx
  readmem(acbf_selected_item_site,6)
  jmp acbf_selected_item_return

acbf_selected_item_saved:
  readmem(acbf_selected_item_site,6)

align 0x10
acbf_selected_item_amount:
  dd 0

acbf_selected_item_site:
  jmp acbf_selected_item_mem
  nop 0x1
acbf_selected_item_return:

registersymbol(acbf_selected_item_site)
registersymbol(acbf_selected_item_saved)
registersymbol(acbf_selected_item_amount)

[DISABLE]
acbf_selected_item_site:
  readmem(acbf_selected_item_saved,6)

unregistersymbol(acbf_selected_item_amount)
unregistersymbol(acbf_selected_item_saved)
unregistersymbol(acbf_selected_item_site)
dealloc(acbf_selected_item_mem)
