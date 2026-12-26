[ENABLE]
aobscanmodule(doom_infinite_crucible_energy_site,DOOMEternalx64vk.exe,F3 0F 10 81 ?? 04 00 00 F3 0F 5E 80 ?? 02 00 00 C3)
assert(doom_infinite_crucible_energy_site,F3 0F 10 81 ?? 04 00 00)
alloc(doom_infinite_crucible_energy_mem,0x1000,doom_infinite_crucible_energy_site)
label(doom_infinite_crucible_energy_return)
label(doom_infinite_crucible_energy_saved)

doom_infinite_crucible_energy_mem:
  db F3 0F 10 80 // movss xmm0, dword ptr [rax] <s2>
  readmem(doom_infinite_crucible_energy_site+0xC,2)
  db 00 00
  db F3 0F 11 81 // movss dword ptr [rcx], xmm0 <s1>
  readmem(doom_infinite_crucible_energy_site+0x4,2)
  db 00 00
  jmp doom_infinite_crucible_energy_return

doom_infinite_crucible_energy_saved:
  readmem(doom_infinite_crucible_energy_site,8)

doom_infinite_crucible_energy_site:
  jmp doom_infinite_crucible_energy_mem
  nop 0x3
doom_infinite_crucible_energy_return:

registersymbol(doom_infinite_crucible_energy_site)
registersymbol(doom_infinite_crucible_energy_saved)

[DISABLE]
doom_infinite_crucible_energy_site:
  readmem(doom_infinite_crucible_energy_saved,8)

unregistersymbol(doom_infinite_crucible_energy_saved)
unregistersymbol(doom_infinite_crucible_energy_site)
dealloc(doom_infinite_crucible_energy_mem)
