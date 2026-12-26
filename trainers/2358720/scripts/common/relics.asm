[ENABLE]
aobscanmodule(bmw_relics_site,b1-Win64-Shipping.exe,4C 63 41 24 48 8B C8 ?? ?? ?? ?? ?? ?? E8 ?? ?? ?? ?? ?? ?? ?? 63)
assert(bmw_relics_site,4C 63 41 24 48 8B C8)
alloc(bmw_relics_mem,0x1000,bmw_relics_site)
label(bmw_relics_code)
label(bmw_relics_return)
label(bmw_relics_saved)
label(bmw_relic_points)

bmw_relics_mem:
  mov r8d,[bmw_relic_points]
  test r8d,r8d
  jle bmw_relics_code
  mov [rcx+0x24],r8d

bmw_relics_code:
  readmem(bmw_relics_site,7)
  jmp bmw_relics_return

bmw_relics_saved:
  readmem(bmw_relics_site,7)

align 0x10
bmw_relic_points:
  dd 0

bmw_relics_site:
  jmp bmw_relics_mem
  nop 0x2
bmw_relics_return:

registersymbol(bmw_relics_site)
registersymbol(bmw_relics_saved)
registersymbol(bmw_relic_points)

[DISABLE]
bmw_relics_site:
  readmem(bmw_relics_saved,7)

unregistersymbol(bmw_relic_points)
unregistersymbol(bmw_relics_saved)
unregistersymbol(bmw_relics_site)
dealloc(bmw_relics_mem)
