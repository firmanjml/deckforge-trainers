[ENABLE]
aobscanmodule(tes_perk_points_site,SkyrimSE.exe,0F B6 80 ?? ?? 00 00 48 8B 5C 24 ?? 48 8B ?? 24)
assert(tes_perk_points_site,0F B6 80 ?? ?? 00 00)
alloc(tes_perk_points_mem,0x1000,tes_perk_points_site)
label(tes_perk_points_write)
label(tes_perk_points_code)
label(tes_perk_points_return)
label(tes_perk_points_saved)
label(tes_perk_amount)

tes_perk_points_mem:
  push rdx
  mov edx,[tes_perk_amount]
  test edx,edx
  jle tes_perk_points_code
  cmp edx,0xFF
  jle tes_perk_points_write
  mov edx,0xFF

tes_perk_points_write:
  db 88 90 // mov [rax+perk offset],dl
  readmem(tes_perk_points_site+0x3,4)

tes_perk_points_code:
  pop rdx
  readmem(tes_perk_points_site,7)
  jmp tes_perk_points_return

tes_perk_points_saved:
  readmem(tes_perk_points_site,7)

align 0x10
tes_perk_amount:
  dd 0

tes_perk_points_site:
  jmp tes_perk_points_mem
  nop 0x2
tes_perk_points_return:

registersymbol(tes_perk_points_site)
registersymbol(tes_perk_points_saved)
registersymbol(tes_perk_amount)

[DISABLE]
tes_perk_points_site:
  readmem(tes_perk_points_saved,7)

unregistersymbol(tes_perk_amount)
unregistersymbol(tes_perk_points_saved)
unregistersymbol(tes_perk_points_site)
dealloc(tes_perk_points_mem)
