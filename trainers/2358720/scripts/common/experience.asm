[ENABLE]
aobscanmodule(bmw_experience_site,b1-Win64-Shipping.exe,48 63 46 48 89 47 48 48 63 46 4C 89 ?? ?? ?? 8B ?? 18 ?? ?? ?? ?? ?? ?? E8)
assert(bmw_experience_site,48 63 46 48 89 47 48)
alloc(bmw_experience_mem,0x1000,bmw_experience_site)
label(bmw_experience_sparks)
label(bmw_experience_code)
label(bmw_experience_return)
label(bmw_experience_saved)
label(bmw_exp_to_add)
label(bmw_sparks_amount)

bmw_experience_mem:
  mov eax,[bmw_exp_to_add]
  test eax,eax
  jle bmw_experience_sparks
  mov dword ptr [bmw_exp_to_add],0
  add [rsi+0x48],eax

bmw_experience_sparks:
  mov eax,[bmw_sparks_amount]
  test eax,eax
  jle bmw_experience_code
  mov dword ptr [bmw_sparks_amount],0
  mov [rsi+0x4C],eax

bmw_experience_code:
  readmem(bmw_experience_site,7)
  jmp bmw_experience_return

bmw_experience_saved:
  readmem(bmw_experience_site,7)

align 0x10
bmw_exp_to_add:
  dd 0

bmw_sparks_amount:
  dd 0

bmw_experience_site:
  jmp bmw_experience_mem
  nop 0x2
bmw_experience_return:

registersymbol(bmw_experience_site)
registersymbol(bmw_experience_saved)
registersymbol(bmw_exp_to_add)
registersymbol(bmw_sparks_amount)

[DISABLE]
bmw_experience_site:
  readmem(bmw_experience_saved,7)

unregistersymbol(bmw_sparks_amount)
unregistersymbol(bmw_exp_to_add)
unregistersymbol(bmw_experience_saved)
unregistersymbol(bmw_experience_site)
dealloc(bmw_experience_mem)
