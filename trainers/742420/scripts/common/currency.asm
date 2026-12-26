[ENABLE]
aobscanmodule(sr_currency_site,SaintsRow_DX12.exe,45 8B E0 48 8B EA ?? 8B ?? 48 85 D2 0F 84 ?? ?? 00 00 65 48 8B)
assert(sr_currency_site,45 8B E0 48 8B EA)
alloc(sr_currency_mem,0x1000,sr_currency_site)
label(sr_currency_at_47)
label(sr_currency_at_69)
label(sr_currency_at_9c)
label(sr_currency_at_b9)
label(sr_currency_return)
label(sr_infinite_money)
label(sr_money_multiplier)
label(sr_infinite_exp)
label(sr_exp_multiplier)

sr_currency_mem:
  cmp r8d,0
  jle sr_currency_at_b9
  test rdx,rdx
  je sr_currency_at_b9
  cmp dword ptr [rdx+8],0x68736163
  jne sr_currency_at_69
  cmp byte ptr [rdx+0xc],0
  jne sr_currency_at_b9
  cmp dword ptr [sr_money_multiplier],0
  je sr_currency_at_47
  push r8
  fild dword ptr [rsp]
  fmul dword ptr [sr_money_multiplier]
  fistp dword ptr [rsp]
  pop r8

sr_currency_at_47:
  cmp dword ptr [sr_infinite_money],1
  jne sr_currency_at_b9
  mov dword ptr [sr_infinite_money],0
  mov r8d,0x98967f
  jmp sr_currency_at_b9

sr_currency_at_69:
  cmp word ptr [rdx+8],0x7078
  jne sr_currency_at_b9
  cmp byte ptr [rdx+0xa],0
  jne sr_currency_at_b9
  cmp dword ptr [sr_exp_multiplier],0
  je sr_currency_at_9c
  push r8
  fild dword ptr [rsp]
  fmul dword ptr [sr_exp_multiplier]
  fistp dword ptr [rsp]
  pop r8

sr_currency_at_9c:
  cmp dword ptr [sr_infinite_exp],1
  jne sr_currency_at_b9
  mov dword ptr [sr_infinite_exp],0
  mov r8d,0x98967f

sr_currency_at_b9:
  mov r12d,r8d
  mov rbp,rdx
  jmp sr_currency_return

align 0x10
sr_infinite_money:
  dd 0

sr_money_multiplier:
  dd 0

sr_infinite_exp:
  dd 0

sr_exp_multiplier:
  dd 0

sr_currency_site:
  jmp sr_currency_mem
  nop 0x1
sr_currency_return:

registersymbol(sr_currency_site)
registersymbol(sr_infinite_money)
registersymbol(sr_money_multiplier)
registersymbol(sr_infinite_exp)
registersymbol(sr_exp_multiplier)

[DISABLE]
sr_currency_site:
  db 45 8B E0 48 8B EA

unregistersymbol(sr_exp_multiplier)
unregistersymbol(sr_infinite_exp)
unregistersymbol(sr_money_multiplier)
unregistersymbol(sr_infinite_money)
unregistersymbol(sr_currency_site)
dealloc(sr_currency_mem)
