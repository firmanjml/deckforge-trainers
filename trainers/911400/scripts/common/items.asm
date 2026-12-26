[ENABLE]
aobscanmodule(ac3_items_site,ACIII.exe,74 07 8B 41 38 03 41 10 C3 8B 41 10 C3)
assert(ac3_items_site,74 07 8B 41 38 03 41 10 C3)
alloc(ac3_items_mem,0x1000,ac3_items_site)
label(ac3_items_at_14)
label(ac3_items_at_24)
label(ac3_items_at_34)
label(ac3_items_at_42)
label(ac3_items_at_44)
label(ac3_items_at_4b)
label(ac3_items_at_50)
label(ac3_items_at_53)
label(ac3_items_end)
label(ac3_items_return)
label(ac3_infinite_money)
label(ac3_infinite_ammo)
label(ac3_infinite_arrows)
label(ac3_infinite_smoke_bombs)

ac3_items_mem:
  pushfq
  mov eax,dword ptr [rcx+8]
  cmp eax,1
  jne ac3_items_at_14
  cmp dword ptr [ac3_infinite_money],1
  je ac3_items_at_44
  jmp ac3_items_at_42

ac3_items_at_14:
  cmp eax,0xb
  jne ac3_items_at_24
  cmp dword ptr [ac3_infinite_ammo],1
  je ac3_items_at_4b
  jmp ac3_items_at_42

ac3_items_at_24:
  cmp eax,0x1f
  jne ac3_items_at_34
  cmp dword ptr [ac3_infinite_arrows],1
  je ac3_items_at_4b
  jmp ac3_items_at_42

ac3_items_at_34:
  cmp eax,5
  jne ac3_items_at_42
  cmp dword ptr [ac3_infinite_smoke_bombs],1
  je ac3_items_at_4b

ac3_items_at_42:
  jmp ac3_items_at_53

ac3_items_at_44:
  mov eax,0x98967f
  jmp ac3_items_at_50

ac3_items_at_4b:
  mov eax,9

ac3_items_at_50:
  mov dword ptr [rcx+0x10],eax

ac3_items_at_53:
  popfq
  je ac3_items_end
  mov eax,dword ptr [rcx+0x38]
  add eax,dword ptr [rcx+0x10]
  ret

ac3_items_end:
  jmp ac3_items_return

align 0x10
ac3_infinite_money:
  dd 0

ac3_infinite_ammo:
  dd 0

ac3_infinite_arrows:
  dd 0

ac3_infinite_smoke_bombs:
  dd 0

ac3_items_site:
  jmp ac3_items_mem
  nop 0x4
ac3_items_return:

registersymbol(ac3_items_site)
registersymbol(ac3_infinite_money)
registersymbol(ac3_infinite_ammo)
registersymbol(ac3_infinite_arrows)
registersymbol(ac3_infinite_smoke_bombs)

[DISABLE]
ac3_items_site:
  db 74 07 8B 41 38 03 41 10 C3

unregistersymbol(ac3_infinite_smoke_bombs)
unregistersymbol(ac3_infinite_arrows)
unregistersymbol(ac3_infinite_ammo)
unregistersymbol(ac3_infinite_money)
unregistersymbol(ac3_items_site)
dealloc(ac3_items_mem)
