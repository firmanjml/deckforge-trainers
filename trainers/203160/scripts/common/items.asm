[ENABLE]
aobscanmodule(tr_ammo_caller,TombRaider.exe,8B ?? ?? 0F B7 ?? 89 45 ?? 8B ?? ?? ?? 00 00 F7 ?? 1B)
aobscanmodule(tr_items_scan,TombRaider.exe,33 C0 ?? ?? C2 04 00 85 C0 74 ?? 66 8B 40 08 5E)
aobscanregion(tr_items_site,tr_items_scan+0xB,tr_items_scan+0xF,66 8B 40 08 5E)
assert(tr_items_site,66 8B 40 08 5E)
alloc(tr_items_mem,0x1000,tr_items_site)
label(tr_items_ammo)
label(tr_items_code)
label(tr_items_return)
label(tr_items_saved)
label(tr_infinite_ammo)
label(tr_salvage_amount)

tr_items_mem:
  push edx
  cmp dword ptr [eax+4],0x8720EBCE // salvage
  jne tr_items_ammo
  mov edx,[tr_salvage_amount]
  test edx,edx
  jle tr_items_ammo
  mov [eax+8],dx

tr_items_ammo:
  cmp dword ptr [tr_infinite_ammo],1
  jne tr_items_code
  cmp dword ptr [esp+0xC],tr_ammo_caller
  jne tr_items_code
  mov word ptr [eax+8],0x3E7

tr_items_code:
  pop edx
  readmem(tr_items_site,5)
  jmp tr_items_return

tr_items_saved:
  readmem(tr_items_site,5)

align 0x10
tr_infinite_ammo:
  dd 0

tr_salvage_amount:
  dd 0

tr_items_site:
  jmp tr_items_mem
tr_items_return:

registersymbol(tr_items_site)
registersymbol(tr_items_saved)
registersymbol(tr_infinite_ammo)
registersymbol(tr_salvage_amount)

[DISABLE]
tr_items_site:
  readmem(tr_items_saved,5)

unregistersymbol(tr_salvage_amount)
unregistersymbol(tr_infinite_ammo)
unregistersymbol(tr_items_saved)
unregistersymbol(tr_items_site)
dealloc(tr_items_mem)
