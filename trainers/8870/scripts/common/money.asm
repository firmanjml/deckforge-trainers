[ENABLE]
aobscanmodule(bsi_money_site,BioShockInfinite.exe,2B 44 24 18 3B D8 7E ?? 8B D8 01 5F)
assert(bsi_money_site,2B 44 24 18 3B D8)
alloc(bsi_money_mem,0x1000,bsi_money_site)
label(bsi_money_at_14)
label(bsi_money_return)
label(bsi_money_multiplier)

bsi_money_mem:
  sub eax,dword ptr [esp+0x18]
  cmp dword ptr [bsi_money_multiplier],0
  je bsi_money_at_14
  imul ebx,dword ptr [bsi_money_multiplier]

bsi_money_at_14:
  cmp ebx,eax
  jmp bsi_money_return

align 0x10
bsi_money_multiplier:
  dd 0

bsi_money_site:
  jmp bsi_money_mem
  nop 0x1
bsi_money_return:

registersymbol(bsi_money_site)
registersymbol(bsi_money_multiplier)

[DISABLE]
bsi_money_site:
  db 2B 44 24 18 3B D8

unregistersymbol(bsi_money_multiplier)
unregistersymbol(bsi_money_site)
dealloc(bsi_money_mem)
