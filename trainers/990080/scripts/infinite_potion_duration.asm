[ENABLE]
aobscanmodule(hl_potion_duration_site,HogwartsLegacy.exe,F3 0F 10 46 40 F3 41 0F 5C C3 F3 0F 11 46 40)
assert(hl_potion_duration_site,F3 0F 10 46 40)
alloc(hl_potion_duration_mem,1024,hl_potion_duration_site)
label(hl_potion_duration_return)

hl_potion_duration_mem:
  pushfq
  push rax
  mov eax,#10000000
  cvtsi2ss xmm0,eax
  mulss xmm0,xmm11
  cvtss2si eax,xmm0
  add [rsi+0x38],rax
  movss xmm0,[rsi+0x40]
  addss xmm0,xmm11
  movss [rsi+0x40],xmm0
  pop rax
  popfq
  jmp hl_potion_duration_return

hl_potion_duration_site:
  jmp hl_potion_duration_mem
hl_potion_duration_return:
registersymbol(hl_potion_duration_site)

[DISABLE]
hl_potion_duration_site:
  db F3 0F 10 46 40
unregistersymbol(hl_potion_duration_site)
dealloc(hl_potion_duration_mem)
