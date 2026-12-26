[ENABLE]
aobscanmodule(tr_experience_site,TombRaider.exe,8B 7D 08 84 C0 8B ?? 0F 45)
assert(tr_experience_site,8B 7D 08 84 C0)
alloc(tr_experience_mem,0x1000,tr_experience_site)
label(tr_exp_bonus_check)
label(tr_experience_code)
label(tr_experience_return)
label(tr_experience_saved)
label(tr_exp_multiplier)
label(tr_max_exp_gain)

tr_experience_mem:
  cmp dword ptr [tr_exp_multiplier],0
  je tr_exp_bonus_check
  fild dword ptr [ebp+8]
  fmul dword ptr [tr_exp_multiplier]
  fistp dword ptr [ebp+8]

tr_exp_bonus_check:
  cmp dword ptr [tr_max_exp_gain],1
  jne tr_experience_code
  mov dword ptr [tr_max_exp_gain],0
  mov dword ptr [ebp+8],0x98967F

tr_experience_code:
  readmem(tr_experience_site,5)
  jmp tr_experience_return

tr_experience_saved:
  readmem(tr_experience_site,5)

align 0x10
tr_exp_multiplier:
  dd 0

tr_max_exp_gain:
  dd 0

tr_experience_site:
  jmp tr_experience_mem
tr_experience_return:

registersymbol(tr_experience_site)
registersymbol(tr_experience_saved)
registersymbol(tr_exp_multiplier)
registersymbol(tr_max_exp_gain)

[DISABLE]
tr_experience_site:
  readmem(tr_experience_saved,5)

unregistersymbol(tr_max_exp_gain)
unregistersymbol(tr_exp_multiplier)
unregistersymbol(tr_experience_saved)
unregistersymbol(tr_experience_site)
dealloc(tr_experience_mem)
