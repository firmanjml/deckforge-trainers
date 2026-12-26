[ENABLE]
aobscanmodule(tr_jump_site,TombRaider.exe,8B CF 50 6A 01 6A 03 E8 ?? ?? ?? ?? 68)
assert(tr_jump_site,8B CF 50 6A 01)
alloc(tr_jump_mem,0x1000,tr_jump_site)
label(tr_jump_code)
label(tr_jump_return)
label(tr_jump_saved)
label(tr_jump_multiplier)

tr_jump_mem:
  cmp dword ptr [tr_jump_multiplier],0
  je tr_jump_code
  test eax,eax
  je tr_jump_code
  fld dword ptr [eax]
  fmul dword ptr [tr_jump_multiplier]
  fstp dword ptr [eax]
  fld dword ptr [eax+4]
  fmul dword ptr [tr_jump_multiplier]
  fstp dword ptr [eax+4]
  fld dword ptr [eax+8]
  fmul dword ptr [tr_jump_multiplier]
  fstp dword ptr [eax+8]

tr_jump_code:
  readmem(tr_jump_site,5)
  jmp tr_jump_return

tr_jump_saved:
  readmem(tr_jump_site,5)

align 0x10
tr_jump_multiplier:
  dd 0

tr_jump_site:
  jmp tr_jump_mem
tr_jump_return:

registersymbol(tr_jump_site)
registersymbol(tr_jump_saved)
registersymbol(tr_jump_multiplier)

[DISABLE]
tr_jump_site:
  readmem(tr_jump_saved,5)

unregistersymbol(tr_jump_multiplier)
unregistersymbol(tr_jump_saved)
unregistersymbol(tr_jump_site)
dealloc(tr_jump_mem)
