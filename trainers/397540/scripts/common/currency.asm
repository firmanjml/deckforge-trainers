[ENABLE]
aobscanmodule(bl3_currency_site,Borderlands3.exe,48 39 51 10 75 03 03 41 18 48 83 C1 ?? ?? 3B ?? 75)
assert(bl3_currency_site,48 39 51 10 75 03 03 41 18)
alloc(bl3_currency_mem,0x1000,bl3_currency_site)
label(bl3_currency_at_23)
label(bl3_currency_at_3c)
label(bl3_currency_at_3f)
label(bl3_currency_end)
label(bl3_currency_return)
label(bl3_money)
label(bl3_eridium)

bl3_currency_mem:
  cmp qword ptr [rcx+0x10],rdx
  jne bl3_currency_end
  push rax
  push rbx
  mov ebx,dword ptr [bl3_money]
  test ebx,ebx
  je bl3_currency_at_23
  mov rax,qword ptr [bl3_money_id]
  cmp rdx,rax
  jne bl3_currency_at_23
  jmp bl3_currency_at_3c

bl3_currency_at_23:
  mov ebx,dword ptr [bl3_eridium]
  test ebx,ebx
  je bl3_currency_at_3f
  mov rax,qword ptr [bl3_eridium_id]
  cmp rdx,rax
  jne bl3_currency_at_3f

bl3_currency_at_3c:
  mov dword ptr [rcx+0x18],ebx

bl3_currency_at_3f:
  pop rbx
  pop rax
  add eax,dword ptr [rcx+0x18]

bl3_currency_end:
  jmp bl3_currency_return

align 0x10
bl3_money:
  dd 0

bl3_eridium:
  dd 0

bl3_currency_site:
  jmp bl3_currency_mem
  nop 0x4
bl3_currency_return:

registersymbol(bl3_currency_site)
registersymbol(bl3_money)
registersymbol(bl3_eridium)

[DISABLE]
bl3_currency_site:
  db 48 39 51 10 75 03 03 41 18

unregistersymbol(bl3_eridium)
unregistersymbol(bl3_money)
unregistersymbol(bl3_currency_site)
dealloc(bl3_currency_mem)
