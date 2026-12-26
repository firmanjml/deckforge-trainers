[ENABLE]
aobscanmodule(fc6_infinite_stamina_site,FC_m64d3d12.dll,48 8B 8E ?? ?? 00 00 0F 28 ?? E8 ?? ?? ?? ?? F3 0F 5E ?? 0F 2F)
assert(fc6_infinite_stamina_site,48 8B 8E ?? ?? 00 00)
alloc(fc6_infinite_stamina_mem,0x1000,fc6_infinite_stamina_site)
label(fc6_infinite_stamina_return)
label(fc6_infinite_stamina_saved)

fc6_infinite_stamina_mem:
  db 48 8B 8E // mov rcx, qword ptr [rsi] <s1>
  readmem(fc6_infinite_stamina_site+0x3,2)
  db 00 00
  movss dword ptr [rcx+0x18],xmm0
  jmp fc6_infinite_stamina_return

fc6_infinite_stamina_saved:
  readmem(fc6_infinite_stamina_site,7)

fc6_infinite_stamina_site:
  jmp fc6_infinite_stamina_mem
  nop 0x2
fc6_infinite_stamina_return:

registersymbol(fc6_infinite_stamina_site)
registersymbol(fc6_infinite_stamina_saved)

[DISABLE]
fc6_infinite_stamina_site:
  readmem(fc6_infinite_stamina_saved,7)

unregistersymbol(fc6_infinite_stamina_saved)
unregistersymbol(fc6_infinite_stamina_site)
dealloc(fc6_infinite_stamina_mem)
