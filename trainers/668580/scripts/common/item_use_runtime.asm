[ENABLE]
aobscanmodule(ah_item_use_hook_site,AtomicHeart-Win64-Shipping.exe,8B 55 30 41 B8 00 00 00 00 ?? ?? ?? 8B ?? 2B C7 0F 49)
assert(ah_item_use_hook_site,8B 55 30 41 B8 00 00 00 00)
alloc(ah_item_use_hook_mem,0x1000,ah_item_use_hook_site)
label(ah_item_use_hook_return)
label(ah_item_use_hook_inc_item)
label(ah_item_use_hook_code)
label(ah_consumables)
label(ah_ammo)

ah_item_use_hook_mem:
  cmp edi,0x0
  jle ah_item_use_hook_code
  mov edx,[ah_consumables]
  or edx,[ah_ammo]
  test edx,edx
  je ah_item_use_hook_code
  mov rdx,[rbp+0x28]
  test rdx,rdx
  je ah_item_use_hook_code
  movzx edx,byte ptr [rdx+0xF0]
  cmp dl,0x2
  jne @f
  cmp dword ptr [ah_consumables],0x1
  je ah_item_use_hook_inc_item
  jmp ah_item_use_hook_code
@@:
  cmp dl,0x6
  jne ah_item_use_hook_code
  cmp dword ptr [ah_ammo],0x1
  je ah_item_use_hook_inc_item
  jmp ah_item_use_hook_code

ah_item_use_hook_inc_item:
  add [rbp+0x30],edi

ah_item_use_hook_code:
  mov edx,[rbp+0x30]
  mov r8d,0x0
  jmp ah_item_use_hook_return

align 0x10
ah_consumables:
  dd 0

ah_ammo:
  dd 0

ah_item_use_hook_site:
  jmp ah_item_use_hook_mem
  nop 0x4
ah_item_use_hook_return:
registersymbol(ah_item_use_hook_site)
registersymbol(ah_consumables)
registersymbol(ah_ammo)

[DISABLE]
ah_item_use_hook_site:
  db 8B 55 30 41 B8 00 00 00 00
unregistersymbol(ah_ammo)
unregistersymbol(ah_consumables)
unregistersymbol(ah_item_use_hook_site)
dealloc(ah_item_use_hook_mem)
