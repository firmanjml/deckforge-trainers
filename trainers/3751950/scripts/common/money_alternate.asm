[ENABLE]
aobscanmodule(acbf_money_alternate_site,ACBlackFlag.exe,8B 54 24 ?? 49 89 E9 E8 ?? ?? ?? ?? 88 ?? 24 ?? ?? 8B ?? 20)
assert(acbf_money_alternate_site,8B 54 24 ?? 49 89 E9)
alloc(acbf_money_alternate_mem,0x1000,acbf_money_alternate_site)
label(acbf_money_alternate_bonus)
label(acbf_money_alternate_code)
label(acbf_money_alternate_return)
label(acbf_money_alternate_saved)
label(acbf_money_alternate_add)
label(acbf_money_alternate_multiplier)

acbf_money_alternate_mem:
  readmem(acbf_money_alternate_site,7)
  cmp edx,1
  jle acbf_money_alternate_code
  cmp dword ptr [acbf_money_alternate_multiplier],0
  jle acbf_money_alternate_bonus
  push rdx
  fild dword ptr [rsp]
  fmul dword ptr [acbf_money_alternate_multiplier]
  fistp dword ptr [rsp]
  pop rdx

acbf_money_alternate_bonus:
  cmp dword ptr [acbf_money_alternate_add],0
  jle acbf_money_alternate_code
  add edx,[acbf_money_alternate_add]
  mov dword ptr [acbf_money_alternate_add],0

acbf_money_alternate_code:
  jmp acbf_money_alternate_return

acbf_money_alternate_saved:
  readmem(acbf_money_alternate_site,7)

align 0x10
acbf_money_alternate_add:
  dd 0

acbf_money_alternate_multiplier:
  dd 0

acbf_money_alternate_site:
  jmp acbf_money_alternate_mem
  nop 0x2
acbf_money_alternate_return:

registersymbol(acbf_money_alternate_site)
registersymbol(acbf_money_alternate_saved)
registersymbol(acbf_money_alternate_add)
registersymbol(acbf_money_alternate_multiplier)

[DISABLE]
acbf_money_alternate_site:
  readmem(acbf_money_alternate_saved,7)

unregistersymbol(acbf_money_alternate_multiplier)
unregistersymbol(acbf_money_alternate_add)
unregistersymbol(acbf_money_alternate_saved)
unregistersymbol(acbf_money_alternate_site)
dealloc(acbf_money_alternate_mem)
