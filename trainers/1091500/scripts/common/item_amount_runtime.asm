[ENABLE]
aobscanmodule(cp_item_amount_site,Cyberpunk2077.exe,8B 4F 78 BA 01 00 00 00 F3 48 0F 2C C0 3B C2 0F 43 D0 33 C0 03 CB)
assert(cp_item_amount_site,8B 4F 78 BA 01 00 00 00)
alloc(cp_item_amount_mem,0x1000,cp_item_amount_site)
label(cp_item_amount_return)
label(cp_item_amount_code)
label(cp_item_amount_skip)
label(cp_items)
label(cp_itemsdecrease)

cp_item_amount_mem:
  mov rax,cp_isplayerinventory
  cmp dword ptr [rax],0x1
  jne cp_item_amount_code
  mov dword ptr [rax],0x0
  cvttss2si rax,xmm0
  cmp eax,0x1
  jle cp_item_amount_code
  cmp eax,#9999
  jg cp_item_amount_code
  cmp ebx,0x0
  jge cp_item_amount_code
  mov ecx,[rdi+0x78]
  mov edx,ebx
  neg edx
  cmp ecx,edx
  jle cp_item_amount_code
  cmp dword ptr [cp_items],0x1
  jne @f
  mov ecx,eax
  dec ecx
  xor ebx,ebx
  jmp cp_item_amount_skip
@@:
  cmp dword ptr [cp_itemsdecrease],0x1
  jne cp_item_amount_code
  xor ebx,ebx

cp_item_amount_code:
  mov ecx,[rdi+0x78]

cp_item_amount_skip:
  mov edx,0x1
  jmp cp_item_amount_return

align 0x10
cp_items:
  dd 0

cp_itemsdecrease:
  dd 0

cp_item_amount_site:
  jmp cp_item_amount_mem
  nop 0x3
cp_item_amount_return:
registersymbol(cp_item_amount_site)
registersymbol(cp_items)
registersymbol(cp_itemsdecrease)

[DISABLE]
cp_item_amount_site:
  db 8B 4F 78 BA 01 00 00 00
unregistersymbol(cp_itemsdecrease)
unregistersymbol(cp_items)
unregistersymbol(cp_item_amount_site)
dealloc(cp_item_amount_mem)
