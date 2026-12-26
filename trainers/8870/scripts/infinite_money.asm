[ENABLE]
aobscanmodule(bsi_infinite_money_site,BioShockInfinite.exe,8B 41 54 C2 04 00 8B)
assert(bsi_infinite_money_site,8B 41 54 C2 04 00)
alloc(bsi_infinite_money_mem,0x1000,bsi_infinite_money_site)
label(bsi_infinite_money_return)

bsi_infinite_money_mem:
  mov eax,0x1869f
  mov dword ptr [ecx+0x54],eax
  ret 4
  jmp bsi_infinite_money_return

bsi_infinite_money_site:
  jmp bsi_infinite_money_mem
  nop 0x1
bsi_infinite_money_return:

registersymbol(bsi_infinite_money_site)

[DISABLE]
bsi_infinite_money_site:
  db 8B 41 54 C2 04 00

unregistersymbol(bsi_infinite_money_site)
dealloc(bsi_infinite_money_mem)
