[ENABLE]
aobscanmodule(acm_infinite_focus_aobfocus,ACMirage.exe,0F 28 F1 48 8B D9 E8 ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? 85 ?? 74 ?? ?? 8B ?? E8)
assert(acm_infinite_focus_aobfocus,0F 28 F1 48 8B D9)
alloc(acm_infinite_focus_newmem,$1000,acm_infinite_focus_aobfocus)
label(acm_infinite_focus_code)
label(acm_infinite_focus_return)

acm_infinite_focus_newmem:
  mov ebx,0x4B18967F
  movd xmm1,ebx
acm_infinite_focus_code:
  movaps xmm6,xmm1
  mov rbx,rcx
  jmp acm_infinite_focus_return

acm_infinite_focus_aobfocus:
  jmp acm_infinite_focus_newmem
  nop
acm_infinite_focus_return:
registersymbol(acm_infinite_focus_aobfocus)

[DISABLE]
acm_infinite_focus_aobfocus:
  db 0F 28 F1 48 8B D9
unregistersymbol(acm_infinite_focus_aobfocus)
dealloc(acm_infinite_focus_newmem)
