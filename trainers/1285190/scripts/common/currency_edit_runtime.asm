[ENABLE]
aobscanmodule(bl4_currency_edit_hook_scan,Borderlands4.exe,74 ?? ?? 8B ?? 10 E8 ?? ?? ?? ?? 48 8B 45 00 48 89 44 24 ?? 8B ?? 08 89 ?? 24)
aobscanregion(bl4_currency_edit_hook_site,bl4_currency_edit_hook_scan+0xB,bl4_currency_edit_hook_scan+0x13,48 8B 45 00 48 89 44 24 ??)
assert(bl4_currency_edit_hook_site,48 8B 45 00 48 89 44 24 ??)
alloc(bl4_currency_edit_hook_mem,0x1000,bl4_currency_edit_hook_site)
label(bl4_currency_edit_hook_return)
label(bl4_currency_edit_hook_saved)
label(bl4_currency_edit_hook_is_cash)
label(bl4_currency_edit_hook_is_eridium)
label(bl4_currency_edit_hook_set_value)
label(bl4_currency_edit_hook_code)

bl4_currency_edit_hook_mem:
  push rax
  push rdx
  mov edx,[rbp]
  cmp edx,0xBDB79254
  je bl4_currency_edit_hook_is_cash
  cmp edx,0xCD4F24CB
  je bl4_currency_edit_hook_is_eridium
  jmp bl4_currency_edit_hook_code

bl4_currency_edit_hook_is_cash:
  mov rax,[bl4_cash]
  jmp bl4_currency_edit_hook_set_value

bl4_currency_edit_hook_is_eridium:
  mov rax,[bl4_eridium]

bl4_currency_edit_hook_set_value:
  test rax,rax
  jle bl4_currency_edit_hook_code
  mov [rbp+0x10],rax

bl4_currency_edit_hook_code:
  pop rdx
  pop rax
  mov rax,[rbp+0x0]
  db 48 89 44 24 // mov [rsp+s1],rax
  readmem(bl4_currency_edit_hook_scan+0x13,1)
  jmp bl4_currency_edit_hook_return

bl4_currency_edit_hook_saved:
  readmem(bl4_currency_edit_hook_site,9)

bl4_currency_edit_hook_site:
  jmp bl4_currency_edit_hook_mem
  nop 0x4
bl4_currency_edit_hook_return:
registersymbol(bl4_currency_edit_hook_site)
registersymbol(bl4_currency_edit_hook_saved)

[DISABLE]
bl4_currency_edit_hook_site:
  readmem(bl4_currency_edit_hook_saved,9)
unregistersymbol(bl4_currency_edit_hook_saved)
unregistersymbol(bl4_currency_edit_hook_site)
dealloc(bl4_currency_edit_hook_mem)
