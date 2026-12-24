[ENABLE]
aobscanmodule(acm_infinite_stamina_aobstamina,ACMirage.exe,F3 0F 10 41 0C F3 0F 5E 41 10 0F 2F ?? 14 73 ?? 80 ?? ?? ?? 00 00 00 75 ?? 0F 2F 05)
assert(acm_infinite_stamina_aobstamina,F3 0F 10 41 0C)
alloc(acm_infinite_stamina_newmem,$1000,acm_infinite_stamina_aobstamina)
label(acm_infinite_stamina_code)
label(acm_infinite_stamina_return)

acm_infinite_stamina_newmem:
acm_infinite_stamina_code:
  movss xmm0,[rcx+10]
  movss [rcx+0C],xmm0
  jmp acm_infinite_stamina_return

acm_infinite_stamina_aobstamina:
  jmp acm_infinite_stamina_newmem
acm_infinite_stamina_return:
registersymbol(acm_infinite_stamina_aobstamina)

[DISABLE]
acm_infinite_stamina_aobstamina:
  db F3 0F 10 41 0C
unregistersymbol(acm_infinite_stamina_aobstamina)
dealloc(acm_infinite_stamina_newmem)
