[ENABLE]
aobscanmodule(rdr_infinite_horse_stamina_site,RDR.exe,F3 0F 10 4A 24 0F 28 ?? F3 0F 5C ?? 0F 2F ?? 72 ?? 0F 28 ?? EB)
assert(rdr_infinite_horse_stamina_site,F3 0F 10 4A 24)
alloc(rdr_infinite_horse_stamina_mem,0x1000,rdr_infinite_horse_stamina_site)
label(rdr_infinite_horse_stamina_return)
label(rdr_infinite_horse_stamina_saved)

rdr_infinite_horse_stamina_mem:
  mov dword ptr [rdx+0x24],0x3F800000 // 1.0
  mov dword ptr [rdx+0x20],0x3F800000
  mov dword ptr [rdx+0x1C],0x3F800000
  movss xmm1,dword ptr [rdx+0x24]
  jmp rdr_infinite_horse_stamina_return

rdr_infinite_horse_stamina_saved:
  readmem(rdr_infinite_horse_stamina_site,5)

rdr_infinite_horse_stamina_site:
  jmp rdr_infinite_horse_stamina_mem
rdr_infinite_horse_stamina_return:

registersymbol(rdr_infinite_horse_stamina_site)
registersymbol(rdr_infinite_horse_stamina_saved)

[DISABLE]
rdr_infinite_horse_stamina_site:
  readmem(rdr_infinite_horse_stamina_saved,5)

unregistersymbol(rdr_infinite_horse_stamina_saved)
unregistersymbol(rdr_infinite_horse_stamina_site)
dealloc(rdr_infinite_horse_stamina_mem)
