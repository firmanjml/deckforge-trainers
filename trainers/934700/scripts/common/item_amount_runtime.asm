[ENABLE]
aobscanmodule(di2_item_amount_hook_site,DeadIsland-Win64-Shipping.exe,48 39 9A ?? ?? 00 00 75 ?? 44 03 41 20 ?? 83 ?? 28 ?? ?? ?? 75)
assert(di2_item_amount_hook_site,48 39 9A ?? ?? 00 00)
alloc(di2_item_amount_hook_mem,0x1000,di2_item_amount_hook_site)
label(di2_item_amount_hook_return)
label(di2_item_amount_hook_saved)
label(di2_item_amount_hook_code)
label(di2_item_amount_hook_skip_code)
label(di2_money)
label(di2_items)

di2_item_amount_hook_mem:
  db 48 39 9A // cmp [rdx+s1],rbx
  readmem(di2_item_amount_hook_site+0x3,4)
  jne di2_item_amount_hook_skip_code
  test rbx,rbx
  je di2_item_amount_hook_skip_code
  push rax
  push rdi
  mov eax,0x1
  cmp eax,0x1
  jne di2_item_amount_hook_code
  mov edi,[di2_money]
  cmp edi,0x0
  jle @f
  mov eax,0x84
  cmp dword ptr [rbx+rax],0x1
  jne @f
  mov eax,0x80
  cmp dword ptr [rbx+rax],#999999999
  jne @f
  mov [rcx+0x20],edi
@@:
  mov rax,di2_inventory
  cmp dword ptr [rax+0x8],0x1
  jne di2_item_amount_hook_code
  mov dword ptr [rax+0x8],0x0
  cmp dword ptr [di2_items],0x1
  jne di2_item_amount_hook_code
  mov rdi,[rax]
  mov eax,0x390
  cmp [rdx+rax],rdi
  jne di2_item_amount_hook_code
  mov eax,0x84
  cmp eax,0x0
  jle di2_item_amount_hook_code
  cmp dword ptr [rbx+rax],0x1
  jne di2_item_amount_hook_code
  mov eax,0x80
  cmp eax,0x0
  jle di2_item_amount_hook_code
  mov edi,[rbx+rax]
  cmp edi,0x1
  jle di2_item_amount_hook_code
  cmp edi,#99999999
  jae di2_item_amount_hook_code
  mov [rcx+0x20],edi

di2_item_amount_hook_code:
  pop rdi
  pop rax

di2_item_amount_hook_skip_code:
  db 48 39 9A // cmp [rdx+s1],rbx
  readmem(di2_item_amount_hook_site+0x3,4)
  jmp di2_item_amount_hook_return

align 0x10
di2_money:
  dd 0

di2_items:
  dd 0

di2_item_amount_hook_saved:
  readmem(di2_item_amount_hook_site,7)

di2_item_amount_hook_site:
  jmp di2_item_amount_hook_mem
  nop 0x2
di2_item_amount_hook_return:
registersymbol(di2_item_amount_hook_site)
registersymbol(di2_item_amount_hook_saved)
registersymbol(di2_money)
registersymbol(di2_items)

[DISABLE]
di2_item_amount_hook_site:
  readmem(di2_item_amount_hook_saved,7)
unregistersymbol(di2_items)
unregistersymbol(di2_money)
unregistersymbol(di2_item_amount_hook_saved)
unregistersymbol(di2_item_amount_hook_site)
dealloc(di2_item_amount_hook_mem)
