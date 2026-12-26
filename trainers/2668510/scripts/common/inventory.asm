[ENABLE]
aobscanmodule(rdr_inventory_scan,RDR.exe,EB ?? ?? 8B ?? ?? 48 8B 05 ?? ?? ?? ?? ?? ?? ?? 48 89 85 ?? ?? 00 00)
aobscanregion(rdr_inventory_site,rdr_inventory_scan+0x10,rdr_inventory_scan+0x16,48 89 85 ?? ?? 00 00)
assert(rdr_inventory_site,48 89 85 ?? ?? 00 00)
alloc(rdr_inventory_mem,0x1000,rdr_inventory_site)
label(rdr_inventory_return)
label(rdr_inventory_saved)
label(rdr_item_base)

rdr_inventory_mem:
  mov [rdr_item_base],rax
  readmem(rdr_inventory_site,7)
  jmp rdr_inventory_return

rdr_inventory_saved:
  readmem(rdr_inventory_site,7)

align 0x10
rdr_item_base:
  dq 0

rdr_inventory_site:
  jmp rdr_inventory_mem
  nop 0x2
rdr_inventory_return:

registersymbol(rdr_inventory_site)
registersymbol(rdr_inventory_saved)
registersymbol(rdr_item_base)

[DISABLE]
rdr_inventory_site:
  readmem(rdr_inventory_saved,7)

unregistersymbol(rdr_item_base)
unregistersymbol(rdr_inventory_saved)
unregistersymbol(rdr_inventory_site)
dealloc(rdr_inventory_mem)
