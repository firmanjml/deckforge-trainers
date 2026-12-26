[ENABLE]
aobscanmodule(bl3_currency_ids_site,Borderlands3.exe,48 8B 97 ?? ?? 00 00 0F 57 C0 F3 0F 7F ?? ?? ?? 48 85 ?? 74)
assert(bl3_currency_ids_site,48 8B 97 ?? ?? 00 00)
alloc(bl3_currency_ids_mem,0x1000,bl3_currency_ids_site)
label(bl3_currency_ids_return)
label(bl3_currency_ids_saved)
label(bl3_money_id)
label(bl3_eridium_id)
label(bl3_golden_key_id)

bl3_currency_ids_mem:
  push rax
  db 48 8D 87 // lea rax, [rdi] <s1>
  readmem(bl3_currency_ids_site+0x3,2)
  db 00 00
  mov rdx,qword ptr [rax+0x10]
  mov qword ptr [bl3_money_id],rdx
  mov rdx,qword ptr [rax+8]
  mov qword ptr [bl3_eridium_id],rdx
  mov rdx,qword ptr [rax]
  mov qword ptr [bl3_golden_key_id],rdx
  pop rax
  jmp bl3_currency_ids_return

bl3_currency_ids_saved:
  readmem(bl3_currency_ids_site,7)

align 0x10
bl3_money_id:
  dq 0

bl3_eridium_id:
  dq 0

bl3_golden_key_id:
  dq 0

bl3_currency_ids_site:
  jmp bl3_currency_ids_mem
  nop 0x2
bl3_currency_ids_return:

registersymbol(bl3_currency_ids_site)
registersymbol(bl3_currency_ids_saved)
registersymbol(bl3_money_id)
registersymbol(bl3_eridium_id)
registersymbol(bl3_golden_key_id)

[DISABLE]
bl3_currency_ids_site:
  readmem(bl3_currency_ids_saved,7)

unregistersymbol(bl3_golden_key_id)
unregistersymbol(bl3_eridium_id)
unregistersymbol(bl3_money_id)
unregistersymbol(bl3_currency_ids_saved)
unregistersymbol(bl3_currency_ids_site)
dealloc(bl3_currency_ids_mem)
