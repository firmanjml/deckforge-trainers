[ENABLE]
aobscanmodule(cp_item_decrease_scan,Cyberpunk2077.exe,E8 ?? ?? ?? ?? 84 C0 74 ?? ?? 8D ?? ?? ?? 00 00 ?? ?? ?? E8 ?? ?? ?? ?? 44 8B CD 45 8B C6 48 ?? ?? 48 8B CE E8 ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? E8)
aobscanregion(cp_item_decrease_site,cp_item_decrease_scan+0x18,cp_item_decrease_scan+0x1D,44 8B CD 45 8B C6)
assert(cp_item_decrease_site,44 8B CD 45 8B C6)
alloc(cp_item_decrease_mem,0x1000,cp_item_decrease_site)
label(cp_item_decrease_return)
label(cp_item_decrease_code)

cp_item_decrease_mem:
  mov rcx,cp_playerinventory
  cmp [rcx],rsi
  jne cp_item_decrease_code
  mov rcx,cp_isplayerinventory
  mov dword ptr [rcx],0x1

cp_item_decrease_code:
  mov r9d,ebp
  mov r8d,r14d
  jmp cp_item_decrease_return

cp_item_decrease_site:
  jmp cp_item_decrease_mem
  nop 0x1
cp_item_decrease_return:
registersymbol(cp_item_decrease_site)

[DISABLE]
cp_item_decrease_site:
  db 44 8B CD 45 8B C6
unregistersymbol(cp_item_decrease_site)
dealloc(cp_item_decrease_mem)
