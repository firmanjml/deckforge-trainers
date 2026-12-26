[ENABLE]
aobscanmodule(tes_shouts_no_cooldown_site,SkyrimSE.exe,48 8B 41 10 48 85 C0 74 05 F3 0F 11 48 18 C3)
assert(tes_shouts_no_cooldown_site,48 8B 41 10 48 85 C0)
alloc(tes_shouts_no_cooldown_mem,0x1000,tes_shouts_no_cooldown_site)
label(tes_shouts_no_cooldown_code)
label(tes_shouts_no_cooldown_return)
label(tes_shouts_no_cooldown_saved)

tes_shouts_no_cooldown_mem:
  mov rax,[rcx+0x10]
  test rax,rax
  je tes_shouts_no_cooldown_code
  xorps xmm1,xmm1

tes_shouts_no_cooldown_code:
  test rax,rax
  jmp tes_shouts_no_cooldown_return

tes_shouts_no_cooldown_saved:
  readmem(tes_shouts_no_cooldown_site,7)

tes_shouts_no_cooldown_site:
  jmp tes_shouts_no_cooldown_mem
  nop 0x2
tes_shouts_no_cooldown_return:

registersymbol(tes_shouts_no_cooldown_site)
registersymbol(tes_shouts_no_cooldown_saved)

[DISABLE]
tes_shouts_no_cooldown_site:
  readmem(tes_shouts_no_cooldown_saved,7)

unregistersymbol(tes_shouts_no_cooldown_saved)
unregistersymbol(tes_shouts_no_cooldown_site)
dealloc(tes_shouts_no_cooldown_mem)
