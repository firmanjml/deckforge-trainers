// No trainer/game executable was run. Multiplier 0 disables the source option.

[ENABLE]
aobscanmodule(hl_loot_site,HogwartsLegacy.exe,49 03 D9 48 8B D3 E8 ?? ?? ?? ?? 8B 53 10 8B ?? 14 8B ?? 18 8B ?? 1C)
assert(hl_loot_site,49 03 D9 48 8B D3)
alloc(hl_loot_mem,1024,hl_loot_site)
label(hl_loot_return)
label(hl_loot_done)
label(hl_loot_check_item)
label(hl_loot_is_money)
label(hl_loot_is_item)
label(hl_loot_apply)
label(hl_loot_money_multiplier)
label(hl_loot_item_multiplier)

hl_loot_mem:
  add rbx,r9
  mov rdx,rbx
  pushfq
  push rcx
  push rdx
  mov edx,[hl_loot_money_multiplier]
  or edx,[hl_loot_item_multiplier]
  je hl_loot_done
  cmp dword ptr [rbx+0x08],8
  jle hl_loot_done
  mov rdx,[rbx]
  test rdx,rdx
  je hl_loot_done
  mov rcx,0x00540055004E004B
  cmp [rdx],rcx
  jne hl_loot_check_item
  cmp dword ptr [rdx+0x08],0x005F0053
  je hl_loot_is_money
hl_loot_check_item:
  mov rcx,0x004D004500540049
  cmp [rdx],rcx
  jne hl_loot_done
  cmp word ptr [rdx+0x08],0x005F
  je hl_loot_is_item
  jmp hl_loot_done
hl_loot_is_money:
  mov edx,[hl_loot_money_multiplier]
  jmp hl_loot_apply
hl_loot_is_item:
  mov edx,[hl_loot_item_multiplier]
hl_loot_apply:
  cmp edx,0
  jle hl_loot_done
  imul edx,[rbx+0x1C]
  mov [rbx+0x1C],edx
hl_loot_done:
  pop rdx
  pop rcx
  popfq
  jmp hl_loot_return

align 4
hl_loot_money_multiplier:
  dd 0
hl_loot_item_multiplier:
  dd 0

hl_loot_site:
  jmp hl_loot_mem
  nop
hl_loot_return:

registersymbol(hl_loot_site)
registersymbol(hl_loot_money_multiplier)
registersymbol(hl_loot_item_multiplier)

[DISABLE]
hl_loot_site:
  db 49 03 D9 48 8B D3
unregistersymbol(hl_loot_item_multiplier)
unregistersymbol(hl_loot_money_multiplier)
unregistersymbol(hl_loot_site)
dealloc(hl_loot_mem)
