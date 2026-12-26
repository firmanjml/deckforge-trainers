[ENABLE]
aobscanmodule(bl2_currency_site,Borderlands2.exe,8B 84 8E A0 02 00 00 5E 5B 5D C2 04 00 CC CC CC)
assert(bl2_currency_site,8B 84 8E A0 02 00 00)
alloc(bl2_currency_mem,0x1000,bl2_currency_site)
label(bl2_infinite_money_end)
label(bl2_infinite_money_skip)
label(bl2_add_money_at_70)
label(bl2_add_money_at_80)
label(bl2_add_money_at_90)
label(bl2_add_money_at_a0)
label(bl2_add_money_end)
label(bl2_add_money_skip)
label(bl2_infinite_eridium_end)
label(bl2_infinite_eridium_skip)
label(bl2_currency_return)
label(bl2_infinite_money)
label(bl2_add_money)
label(bl2_infinite_eridium)

bl2_currency_mem:
  cmp dword ptr [bl2_infinite_money],1
  jne bl2_infinite_money_skip
  cmp dword ptr [esi+ecx*4+0x3c],0
  je bl2_infinite_money_end
  cmp dword ptr [esi+ecx*4+0x40],0
  je bl2_infinite_money_end
  cmp dword ptr [esi+ecx*4+0x2a0],0
  je bl2_infinite_money_end
  mov dword ptr [esi+ecx*4+0x2a0],0x5f5e0ff

bl2_infinite_money_end:

bl2_infinite_money_skip:
  cmp dword ptr [bl2_add_money],1
  jne bl2_add_money_skip
  cmp dword ptr [esi+ecx*4+0x3c],0
  je bl2_add_money_end
  cmp dword ptr [esi+ecx*4+0x40],0
  je bl2_add_money_end
  cmp dword ptr [esi+ecx*4+0x2a0],0
  je bl2_add_money_end
  cmp dword ptr [esi+ecx*4+0x2a0],0x989680
  jg bl2_add_money_at_90
  cmp dword ptr [esi+ecx*4+0x2a0],0xf4240
  jg bl2_add_money_at_80
  cmp dword ptr [esi+ecx*4+0x2a0],0x186a0
  jg bl2_add_money_at_70
  add dword ptr [esi+ecx*4+0x2a0],0x1f4
  jmp bl2_add_money_at_a0

bl2_add_money_at_70:
  add dword ptr [esi+ecx*4+0x2a0],0x1388
  jmp bl2_add_money_at_a0

bl2_add_money_at_80:
  add dword ptr [esi+ecx*4+0x2a0],0xc350
  jmp bl2_add_money_at_a0

bl2_add_money_at_90:
  add dword ptr [esi+ecx*4+0x2a0],0x7a120
  jmp bl2_add_money_at_a0

bl2_add_money_at_a0:
  cmp dword ptr [esi+ecx*4+0x2a0],0x5f5e0ff
  jle bl2_add_money_end
  mov dword ptr [esi+ecx*4+0x2a0],0x5f5e0ff

bl2_add_money_end:

bl2_add_money_skip:
  cmp dword ptr [bl2_infinite_eridium],1
  jne bl2_infinite_eridium_skip
  cmp dword ptr [esi+ecx*4+0x3c],0
  je bl2_infinite_eridium_end
  cmp dword ptr [esi+ecx*4+0x40],0
  je bl2_infinite_eridium_end
  cmp dword ptr [esi+ecx*4+0x2a0],0
  je bl2_infinite_eridium_end
  mov dword ptr [esi+ecx*4+0x2b4],0x63

bl2_infinite_eridium_end:

bl2_infinite_eridium_skip:
  mov eax,dword ptr [esi+ecx*4+0x2a0]
  jmp bl2_currency_return

align 0x10
bl2_infinite_money:
  dd 0

bl2_add_money:
  dd 0

bl2_infinite_eridium:
  dd 0

bl2_currency_site:
  jmp bl2_currency_mem
  nop 0x2
bl2_currency_return:

registersymbol(bl2_currency_site)
registersymbol(bl2_infinite_money)
registersymbol(bl2_add_money)
registersymbol(bl2_infinite_eridium)

[DISABLE]
bl2_currency_site:
  db 8B 84 8E A0 02 00 00

unregistersymbol(bl2_infinite_eridium)
unregistersymbol(bl2_add_money)
unregistersymbol(bl2_infinite_money)
unregistersymbol(bl2_currency_site)
dealloc(bl2_currency_mem)
