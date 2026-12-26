[ENABLE]
aobscanmodule(sht_items_scan,Townfall-Win64-Shipping.exe,EB ?? 8B 58 10 48 85 C9 74)
aobscanregion(sht_items_site,sht_items_scan+0x2,sht_items_scan+0x7,8B 58 10 48 85 C9)
assert(sht_items_site,8B 58 10 48 85 C9)
alloc(sht_items_mem,0x1000,sht_items_site)
label(sht_items_code)
label(sht_items_return)
label(sht_items_saved)
label(sht_infinite_ammo)
label(sht_ammo_count_active)
label(sht_ammo_count_stack)

sht_items_mem:
  cmp dword ptr [sht_infinite_ammo],1
  jne sht_items_code
  cmp dword ptr [sht_ammo_count_active],1
  jne sht_items_code
  mov rbx,[sht_ammo_count_stack]
  sub rbx,rsp
  cmp rbx,0x300
  ja sht_items_code
  mov dword ptr [rax+0x10],0x3E7

sht_items_code:
  readmem(sht_items_site,6)
  jmp sht_items_return

sht_items_saved:
  readmem(sht_items_site,6)

align 0x10
sht_infinite_ammo:
  dd 0

sht_ammo_count_active:
  dd 0

sht_ammo_count_stack:
  dq 0

sht_items_site:
  jmp sht_items_mem
  nop 0x1
sht_items_return:

registersymbol(sht_items_site)
registersymbol(sht_items_saved)
registersymbol(sht_infinite_ammo)
registersymbol(sht_ammo_count_active)
registersymbol(sht_ammo_count_stack)

[DISABLE]
// The memory stays mapped: code of other components can still read it.
sht_items_site:
  readmem(sht_items_saved,6)

unregistersymbol(sht_ammo_count_stack)
unregistersymbol(sht_ammo_count_active)
unregistersymbol(sht_infinite_ammo)
unregistersymbol(sht_items_saved)
unregistersymbol(sht_items_site)
