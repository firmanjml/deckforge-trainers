[ENABLE]
aobscanmodule(fc6_experience_scan,FC_m64d3d12.dll,45 85 E4 0F 84 ?? ?? 00 00 48 8D 8E ?? ?? 00 00 E8 ?? ?? ?? ?? 84 C0 0F 84 ?? ?? 00 00)
aobscanregion(fc6_experience_site,fc6_experience_scan+0x9,fc6_experience_scan+0xF,48 8D 8E ?? ?? 00 00)
assert(fc6_experience_site,48 8D 8E ?? ?? 00 00)
alloc(fc6_experience_mem,0x1000,fc6_experience_site)
label(fc6_experience_at_1d)
label(fc6_experience_at_30)
label(fc6_experience_return)
label(fc6_experience_saved)
label(fc6_infinite_exp)
label(fc6_exp_multiplier)

fc6_experience_mem:
  cmp dword ptr [fc6_exp_multiplier],0
  je fc6_experience_at_1d
  push r12
  fild dword ptr [rsp]
  fmul dword ptr [fc6_exp_multiplier]
  fistp dword ptr [rsp]
  pop r12

fc6_experience_at_1d:
  cmp dword ptr [fc6_infinite_exp],1
  jne fc6_experience_at_30
  mov r12d,0x98967f

fc6_experience_at_30:
  db 48 8D 8E // lea rcx, [rsi] <s1>
  readmem(fc6_experience_scan+0xC,2)
  db 00 00
  jmp fc6_experience_return

fc6_experience_saved:
  readmem(fc6_experience_site,7)

align 0x10
fc6_infinite_exp:
  dd 0

fc6_exp_multiplier:
  dd 0

fc6_experience_site:
  jmp fc6_experience_mem
  nop 0x2
fc6_experience_return:

registersymbol(fc6_experience_site)
registersymbol(fc6_experience_saved)
registersymbol(fc6_infinite_exp)
registersymbol(fc6_exp_multiplier)

[DISABLE]
fc6_experience_site:
  readmem(fc6_experience_saved,7)

unregistersymbol(fc6_exp_multiplier)
unregistersymbol(fc6_infinite_exp)
unregistersymbol(fc6_experience_saved)
unregistersymbol(fc6_experience_site)
dealloc(fc6_experience_mem)
