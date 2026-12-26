[ENABLE]
aobscanmodule(di2_item_check_hook_site,DeadIsland-Win64-Shipping.exe,48 8B 8B 30 01 00 00 48 8B D7 E8 ?? ?? ?? ?? 85 C0 0F 8F ?? ?? 00 00)
assert(di2_item_check_hook_site,48 8B 8B 30 01 00 00)
alloc(di2_item_check_hook_mem,0x1000,di2_item_check_hook_site)
label(di2_item_check_hook_return)
label(di2_item_check_hook_code)
label(di2_inventory)
label(di2_isitem)

di2_item_check_hook_mem:
  push rax
  mov rcx,[rbx+0x130]
  mov [di2_inventory],rcx
  mov dword ptr [di2_isitem],0x0
  cmp dword ptr [rbx+0x40],#31
  jne di2_item_check_hook_code
  test rdi,rdi
  je di2_item_check_hook_code
  mov eax,0x84
  cmp eax,0x0
  jle di2_item_check_hook_code
  cmp dword ptr [rdi+rax],0x1
  jne di2_item_check_hook_code
  mov eax,0x80
  cmp eax,0x0
  jle di2_item_check_hook_code
  mov edx,[rdi+rax]
  cmp edx,0x1
  jle di2_item_check_hook_code
  cmp edx,#999999999
  jae di2_item_check_hook_code
  mov dword ptr [di2_isitem],0x1

di2_item_check_hook_code:
  pop rax
  jmp di2_item_check_hook_return

align 0x10
di2_inventory:
  dq 0

di2_isitem:
  dd 0

di2_item_check_hook_site:
  jmp di2_item_check_hook_mem
  nop 0x2
di2_item_check_hook_return:
registersymbol(di2_item_check_hook_site)
registersymbol(di2_inventory)
registersymbol(di2_isitem)

[DISABLE]
di2_item_check_hook_site:
  db 48 8B 8B 30 01 00 00
unregistersymbol(di2_isitem)
unregistersymbol(di2_inventory)
unregistersymbol(di2_item_check_hook_site)
dealloc(di2_item_check_hook_mem)
