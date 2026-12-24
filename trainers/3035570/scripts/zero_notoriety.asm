[ENABLE]
aobscanmodule(acm_zero_notoriety_aobnotoriety,ACMirage.exe,F3 0F 10 40 20 0F 2F ?? 76 ?? F3 0F 58 ?? ?? 83 ?? 08 ?? 3B ?? 75 ?? ?? 83 ?? 08 F3 0F 58)
assert(acm_zero_notoriety_aobnotoriety,F3 0F 10 40 20)
alloc(acm_zero_notoriety_newmem,$1000,acm_zero_notoriety_aobnotoriety)
label(acm_zero_notoriety_code)
label(acm_zero_notoriety_return)

acm_zero_notoriety_newmem:
acm_zero_notoriety_code:
  xorps xmm0,xmm0
  movss [rax+20],xmm0
  jmp acm_zero_notoriety_return

acm_zero_notoriety_aobnotoriety:
  jmp acm_zero_notoriety_newmem
acm_zero_notoriety_return:
registersymbol(acm_zero_notoriety_aobnotoriety)

[DISABLE]
acm_zero_notoriety_aobnotoriety:
  db F3 0F 10 40 20
unregistersymbol(acm_zero_notoriety_aobnotoriety)
dealloc(acm_zero_notoriety_newmem)
