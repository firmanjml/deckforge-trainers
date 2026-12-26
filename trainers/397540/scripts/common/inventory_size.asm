[ENABLE]
aobscanmodule(bl3_inventory_size_site,Borderlands3.exe,E8 ?? ?? ?? ?? 4C 8D ?? ?? ?? 00 00 89 ?? ?? ?? 00 00 33 ?? ?? ?? ?? E8)
assert(bl3_inventory_size_site,E8 ?? ?? ?? ??)
alloc(bl3_inventory_size_mem,0x1000,bl3_inventory_size_site)
label(bl3_inventory_size_call)
label(bl3_inventory_size_return)
label(bl3_inventory_size_saved)
label(bl3_inventory_size)

bl3_inventory_size_mem:
  mov r11,bl3_inventory_size_return
  movsxd r10,dword ptr [bl3_inventory_size_saved+1]
  add r11,r10
  cmp dword ptr [bl3_inventory_size],0
  je bl3_inventory_size_call
  cmp word ptr [r11],0x818B
  jne bl3_inventory_size_call
  movsxd r10,dword ptr [r11+2]
  mov eax,dword ptr [bl3_inventory_size]
  mov dword ptr [rcx+r10],eax

bl3_inventory_size_call:
  call r11
  jmp bl3_inventory_size_return

bl3_inventory_size_saved:
  readmem(bl3_inventory_size_site,5)

align 0x10
bl3_inventory_size:
  dd 0

bl3_inventory_size_site:
  jmp bl3_inventory_size_mem
bl3_inventory_size_return:

registersymbol(bl3_inventory_size_site)
registersymbol(bl3_inventory_size_saved)
registersymbol(bl3_inventory_size)

[DISABLE]
bl3_inventory_size_site:
  readmem(bl3_inventory_size_saved,5)
unregistersymbol(bl3_inventory_size)
unregistersymbol(bl3_inventory_size_saved)
unregistersymbol(bl3_inventory_size_site)
dealloc(bl3_inventory_size_mem)
