[ENABLE]
aobscanmodule(cp_inventory_site,Cyberpunk2077.exe,48 8B 48 10 ?? 85 ?? 74 ?? ?? ?? ?? ?? 48 83 65)
assert(cp_inventory_site,48 8B 48 10 ?? 85 ??)
alloc(cp_inventory_mem,0x1000,cp_inventory_site)
label(cp_inventory_return)
label(cp_inventory_saved)
label(cp_inventory_code)
label(cp_playerinventory)
label(cp_isplayerinventory)

cp_inventory_mem:
  mov rcx,[rax+0x10]
  cmp qword ptr [rax+0x8],0x1
  jne cp_inventory_code
  mov [cp_playerinventory],rcx

cp_inventory_code:
  readmem(cp_inventory_site+0x4,1)
  db 85
  readmem(cp_inventory_site+0x6,1)
  jmp cp_inventory_return

align 0x10
cp_playerinventory:
  dq 0

cp_isplayerinventory:
  dd 0

cp_inventory_saved:
  readmem(cp_inventory_site,7)

cp_inventory_site:
  jmp cp_inventory_mem
  nop 0x2
cp_inventory_return:
registersymbol(cp_inventory_site)
registersymbol(cp_inventory_saved)
registersymbol(cp_playerinventory)
registersymbol(cp_isplayerinventory)

[DISABLE]
cp_inventory_site:
  readmem(cp_inventory_saved,7)
unregistersymbol(cp_isplayerinventory)
unregistersymbol(cp_playerinventory)
unregistersymbol(cp_inventory_saved)
unregistersymbol(cp_inventory_site)
dealloc(cp_inventory_mem)
