[ENABLE]
aobscanmodule(doom_infinite_hammer_energy_site,DOOMEternalx64vk.exe,48 8D 8F ?? 05 00 00 48 8B 01 FF 90 ?? ?? 00 00 48 8B ?? 24 ?? 48 8D ?? ?? ?? 00 00 E8 ?? ?? ?? ?? 48 8B)
assert(doom_infinite_hammer_energy_site,48 8D 8F ?? 05 00 00)
alloc(doom_infinite_hammer_energy_mem,0x1000,doom_infinite_hammer_energy_site)
label(doom_infinite_hammer_energy_end)
label(doom_infinite_hammer_energy_return)
label(doom_infinite_hammer_energy_saved)

doom_infinite_hammer_energy_mem:
  db 48 8D 8F // lea rcx, [rdi] <s1>
  readmem(doom_infinite_hammer_energy_site+0x3,2)
  db 00 00
  cmp dword ptr [rcx+0x10],0x40400000
  jg doom_infinite_hammer_energy_end
  mov dword ptr [rcx+8],0x40400000

doom_infinite_hammer_energy_end:
  jmp doom_infinite_hammer_energy_return

doom_infinite_hammer_energy_saved:
  readmem(doom_infinite_hammer_energy_site,7)

doom_infinite_hammer_energy_site:
  jmp doom_infinite_hammer_energy_mem
  nop 0x2
doom_infinite_hammer_energy_return:

registersymbol(doom_infinite_hammer_energy_site)
registersymbol(doom_infinite_hammer_energy_saved)

[DISABLE]
doom_infinite_hammer_energy_site:
  readmem(doom_infinite_hammer_energy_saved,7)

unregistersymbol(doom_infinite_hammer_energy_saved)
unregistersymbol(doom_infinite_hammer_energy_site)
dealloc(doom_infinite_hammer_energy_mem)
