[ENABLE]
aobscanmodule(bl4_currency_change_hook_scan,Borderlands4.exe,E8 ?? ?? ?? ?? 4C 8B 08 89 D9 4C 01 C9 48 ?? ?? FF FF FF FF ?? 0F 43)
aobscanregion(bl4_currency_change_hook_site,bl4_currency_change_hook_scan+0x5,bl4_currency_change_hook_scan+0x9,4C 8B 08 89 D9)
assert(bl4_currency_change_hook_site,4C 8B 08 89 D9)
alloc(bl4_currency_change_hook_mem,0x1000,bl4_currency_change_hook_site)
label(bl4_currency_change_hook_return)
label(bl4_currency_change_hook_is_cash)
label(bl4_currency_change_hook_is_eridium)
label(bl4_currency_change_hook_set_value)
label(bl4_currency_change_hook_set_multiplier)
label(bl4_currency_change_hook_code)
label(bl4_cash)
label(bl4_eridium)
label(bl4_cashmul)
label(bl4_eridiummul)

bl4_currency_change_hook_mem:
  push rax
  push rdx
  push rcx
  cmp qword ptr [rax],0x0
  jle bl4_currency_change_hook_code
  lea rcx,[rax-0x10]
  mov edx,[rcx]
  cmp edx,0xBDB79254
  je bl4_currency_change_hook_is_cash
  cmp edx,0xCD4F24CB
  je bl4_currency_change_hook_is_eridium
  jmp bl4_currency_change_hook_code

bl4_currency_change_hook_is_cash:
  mov rdx,[bl4_cash]
  test rdx,rdx
  jle @f
  jmp bl4_currency_change_hook_set_value
@@:
  lea rdx,[bl4_cashmul]
  jmp bl4_currency_change_hook_set_multiplier

bl4_currency_change_hook_is_eridium:
  mov rdx,[bl4_eridium]
  test rdx,rdx
  jle @f
  jmp bl4_currency_change_hook_set_value
@@:
  lea rdx,[bl4_eridiummul]
  jmp bl4_currency_change_hook_set_multiplier

bl4_currency_change_hook_set_value:
  mov [rcx+0x10],rdx
  sub [rcx+0x10],rbx
  jmp bl4_currency_change_hook_code

bl4_currency_change_hook_set_multiplier:
  cmp ebx,0x0
  jle bl4_currency_change_hook_code
  cmp dword ptr [rdx],0x0
  jle bl4_currency_change_hook_code
  push rbx
  fild dword ptr [rsp]
  fmul dword ptr [rdx]
  fistp dword ptr [rsp]
  pop rbx

bl4_currency_change_hook_code:
  pop rcx
  pop rdx
  pop rax
  mov r9,[rax]
  mov ecx,ebx
  jmp bl4_currency_change_hook_return

align 0x10
bl4_cash:
  dq 0

bl4_eridium:
  dq 0

bl4_cashmul:
  dd 0

bl4_eridiummul:
  dd 0

bl4_currency_change_hook_site:
  jmp bl4_currency_change_hook_mem
bl4_currency_change_hook_return:
registersymbol(bl4_currency_change_hook_site)
registersymbol(bl4_cash)
registersymbol(bl4_eridium)
registersymbol(bl4_cashmul)
registersymbol(bl4_eridiummul)

[DISABLE]
bl4_currency_change_hook_site:
  db 4C 8B 08 89 D9
unregistersymbol(bl4_eridiummul)
unregistersymbol(bl4_cashmul)
unregistersymbol(bl4_eridium)
unregistersymbol(bl4_cash)
unregistersymbol(bl4_currency_change_hook_site)
dealloc(bl4_currency_change_hook_mem)
