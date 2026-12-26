[ENABLE]
aobscanmodule(bl4_vending_machine_hook_site,Borderlands4.exe,80 BE ?? ?? 00 00 01 75 ?? 80 ?? ?? ?? ?? ?? 03 ?? ?? ?? 8D ?? ?? ?? 00 00 83 ?? ?? ?? 00 00 00)
assert(bl4_vending_machine_hook_site,80 BE ?? ?? 00 00 01)
alloc(bl4_vending_machine_hook_mem,0x1000,bl4_vending_machine_hook_site)
label(bl4_vending_machine_hook_return)
label(bl4_vending_machine_hook_saved)
label(bl4_vending_machine_hook_code)
label(bl4_vendingmachine_refresh)

bl4_vending_machine_hook_mem:
  cmp dword ptr [bl4_vendingmachine_refresh],0x1
  jne bl4_vending_machine_hook_code
  db C6 86 // mov byte ptr [rsi+s1],01
  readmem(bl4_vending_machine_hook_site+0x2,4)
  db 01

bl4_vending_machine_hook_code:
  db 80 BE // cmp byte ptr [rsi+s1],01
  readmem(bl4_vending_machine_hook_site+0x2,4)
  db 01
  jmp bl4_vending_machine_hook_return

align 0x10
bl4_vendingmachine_refresh:
  dd 0

bl4_vending_machine_hook_saved:
  readmem(bl4_vending_machine_hook_site,7)

bl4_vending_machine_hook_site:
  jmp bl4_vending_machine_hook_mem
  nop 0x2
bl4_vending_machine_hook_return:
registersymbol(bl4_vending_machine_hook_site)
registersymbol(bl4_vending_machine_hook_saved)
registersymbol(bl4_vendingmachine_refresh)

[DISABLE]
bl4_vending_machine_hook_site:
  readmem(bl4_vending_machine_hook_saved,7)
unregistersymbol(bl4_vendingmachine_refresh)
unregistersymbol(bl4_vending_machine_hook_saved)
unregistersymbol(bl4_vending_machine_hook_site)
dealloc(bl4_vending_machine_hook_mem)
