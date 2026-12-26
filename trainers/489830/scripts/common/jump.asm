[ENABLE]
aobscanmodule(tes_jump_site,SkyrimSE.exe,0F 11 8F 90 00 00 00 FF 50 ?? F3 0F 10)
assert(tes_jump_site,0F 11 8F 90 00 00 00)
alloc(tes_jump_mem,0x1000,tes_jump_site)
label(tes_jump_code)
label(tes_jump_return)
label(tes_jump_saved)
label(tes_jump_factor)

tes_jump_mem:
  readmem(tes_jump_site,7)
  cmp dword ptr [tes_jump_factor],0
  je tes_jump_code
  fld dword ptr [rdi+0x98]
  fmul dword ptr [tes_jump_factor]
  fstp dword ptr [rdi+0x98]

tes_jump_code:
  jmp tes_jump_return

tes_jump_saved:
  readmem(tes_jump_site,7)

align 0x10
tes_jump_factor:
  dd 0

tes_jump_site:
  jmp tes_jump_mem
  nop 0x2
tes_jump_return:

registersymbol(tes_jump_site)
registersymbol(tes_jump_saved)
registersymbol(tes_jump_factor)

[DISABLE]
tes_jump_site:
  readmem(tes_jump_saved,7)

unregistersymbol(tes_jump_factor)
unregistersymbol(tes_jump_saved)
unregistersymbol(tes_jump_site)
dealloc(tes_jump_mem)
