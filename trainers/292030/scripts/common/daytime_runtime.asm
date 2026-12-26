[ENABLE]
aobscanmodule(w3_daytime_hook_scan,witcher3.exe,C4 E3 71 0A CA 01 C4 E1 FA 2C C1 01 41 08)
aobscanregion(w3_daytime_hook_site,w3_daytime_hook_scan+0x6,w3_daytime_hook_scan+0xA,C4 E1 FA 2C C1)
assert(w3_daytime_hook_site,C4 E1 FA 2C C1)
alloc(w3_daytime_hook_mem,0x1000,w3_daytime_hook_site)
label(w3_daytime_hook_return)
label(w3_daytime_hook_code)
label(w3_daytime)
label(w3_change_daytime)

w3_daytime_hook_mem:
  cvttss2si rax,xmm1
  cmp eax,#10
  ja w3_daytime_hook_code
  cmp dword ptr [w3_daytime],0x1
  jne @f
  xor eax,eax
@@:
  cmp dword ptr [w3_change_daytime],0x1
  jne w3_daytime_hook_code
  mov eax,#3600
  mov dword ptr [w3_change_daytime],0x0

w3_daytime_hook_code:
  jmp w3_daytime_hook_return

align 0x10
w3_daytime:
  dd 0

w3_change_daytime:
  dd 0

w3_daytime_hook_site:
  jmp w3_daytime_hook_mem
w3_daytime_hook_return:
registersymbol(w3_daytime_hook_site)
registersymbol(w3_daytime)
registersymbol(w3_change_daytime)

[DISABLE]
w3_daytime_hook_site:
  db C4 E1 FA 2C C1
unregistersymbol(w3_change_daytime)
unregistersymbol(w3_daytime)
unregistersymbol(w3_daytime_hook_site)
dealloc(w3_daytime_hook_mem)
