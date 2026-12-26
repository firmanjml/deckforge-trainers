[ENABLE]
aobscanmodule(lom_money_site,Legend of Mana.exe,8B 48 4C 81 F9 80 96 98 00 76 ?? ?? 33 ?? ?? 8D)
assert(lom_money_site,8B 48 4C 81 F9 80 96 98 00)
alloc(lom_money_mem,0x1000,lom_money_site)
label(lom_money_code)
label(lom_money_return)
label(lom_money_saved)
label(lom_money_amount)

lom_money_mem:
  mov ecx,[lom_money_amount]
  test ecx,ecx
  jle lom_money_code
  mov [rax+0x4C],ecx

lom_money_code:
  readmem(lom_money_site,9)
  jmp lom_money_return

lom_money_saved:
  readmem(lom_money_site,9)

align 0x10
lom_money_amount:
  dd 0

lom_money_site:
  jmp lom_money_mem
  nop 0x4
lom_money_return:

registersymbol(lom_money_site)
registersymbol(lom_money_saved)
registersymbol(lom_money_amount)

[DISABLE]
lom_money_site:
  readmem(lom_money_saved,9)

unregistersymbol(lom_money_amount)
unregistersymbol(lom_money_saved)
unregistersymbol(lom_money_site)
dealloc(lom_money_mem)
