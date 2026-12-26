[ENABLE]
aobscanmodule(tes_jump_alternate_site,SkyrimSE.exe,0F 29 8F 90 00 00 00 FF 50 ?? 0F 28)
assert(tes_jump_alternate_site,0F 29 8F 90 00 00 00)
alloc(tes_jump_alternate_mem,0x1000,tes_jump_alternate_site)
label(tes_jump_alternate_code)
label(tes_jump_alternate_return)
label(tes_jump_alternate_saved)
label(tes_jump_alternate_factor)

tes_jump_alternate_mem:
  readmem(tes_jump_alternate_site,7)
  cmp dword ptr [tes_jump_alternate_factor],0
  je tes_jump_alternate_code
  fld dword ptr [rdi+0x98]
  fmul dword ptr [tes_jump_alternate_factor]
  fstp dword ptr [rdi+0x98]

tes_jump_alternate_code:
  jmp tes_jump_alternate_return

tes_jump_alternate_saved:
  readmem(tes_jump_alternate_site,7)

align 0x10
tes_jump_alternate_factor:
  dd 0

tes_jump_alternate_site:
  jmp tes_jump_alternate_mem
  nop 0x2
tes_jump_alternate_return:

registersymbol(tes_jump_alternate_site)
registersymbol(tes_jump_alternate_saved)
registersymbol(tes_jump_alternate_factor)

[DISABLE]
tes_jump_alternate_site:
  readmem(tes_jump_alternate_saved,7)

unregistersymbol(tes_jump_alternate_factor)
unregistersymbol(tes_jump_alternate_saved)
unregistersymbol(tes_jump_alternate_site)
dealloc(tes_jump_alternate_mem)
