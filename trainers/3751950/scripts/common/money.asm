[ENABLE]
aobscanmodule(acbf_money_scan,ACBlackFlag.exe,4C ?? ?? 89 FA 49 89 F1 E8 ?? ?? ?? ?? 89 ?? ?? 8B ?? 20)
aobscanregion(acbf_money_site,acbf_money_scan+0x3,acbf_money_scan+0x7,89 FA 49 89 F1)
assert(acbf_money_site,89 FA 49 89 F1)
alloc(acbf_money_mem,0x1000,acbf_money_site)
label(acbf_money_bonus)
label(acbf_money_code)
label(acbf_money_return)
label(acbf_money_saved)
label(acbf_money_add)
label(acbf_money_multiplier)

acbf_money_mem:
  cmp edi,1
  jle acbf_money_code
  cmp dword ptr [acbf_money_multiplier],0
  jle acbf_money_bonus
  push rdi
  fild dword ptr [rsp]
  fmul dword ptr [acbf_money_multiplier]
  fistp dword ptr [rsp]
  pop rdi

acbf_money_bonus:
  cmp dword ptr [acbf_money_add],0
  jle acbf_money_code
  add edi,[acbf_money_add]
  mov dword ptr [acbf_money_add],0

acbf_money_code:
  readmem(acbf_money_site,5)
  jmp acbf_money_return

acbf_money_saved:
  readmem(acbf_money_site,5)

align 0x10
acbf_money_add:
  dd 0

acbf_money_multiplier:
  dd 0

acbf_money_site:
  jmp acbf_money_mem
acbf_money_return:

registersymbol(acbf_money_site)
registersymbol(acbf_money_saved)
registersymbol(acbf_money_add)
registersymbol(acbf_money_multiplier)

[DISABLE]
acbf_money_site:
  readmem(acbf_money_saved,5)

unregistersymbol(acbf_money_multiplier)
unregistersymbol(acbf_money_add)
unregistersymbol(acbf_money_saved)
unregistersymbol(acbf_money_site)
dealloc(acbf_money_mem)
