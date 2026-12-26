[ENABLE]
aobscanmodule(doom_infinite_rune_energy_site,DOOMEternalx64vk.exe,80 79 10 00 48 8B DA 48 ?? ?? 0F 84 ?? ?? 00 00 48 8B ?? ?? ?? ?? ?? 0F 29)
assert(doom_infinite_rune_energy_site,80 79 10 00 48 8B DA)
alloc(doom_infinite_rune_energy_mem,0x1000,doom_infinite_rune_energy_site)
label(doom_infinite_rune_energy_return)

doom_infinite_rune_energy_mem:
  mov dword ptr [rcx+0x1c],0x4479c000
  cmp byte ptr [rcx+0x10],0
  mov rbx,rdx
  jmp doom_infinite_rune_energy_return

doom_infinite_rune_energy_site:
  jmp doom_infinite_rune_energy_mem
  nop 0x2
doom_infinite_rune_energy_return:

registersymbol(doom_infinite_rune_energy_site)

[DISABLE]
doom_infinite_rune_energy_site:
  db 80 79 10 00 48 8B DA

unregistersymbol(doom_infinite_rune_energy_site)
dealloc(doom_infinite_rune_energy_mem)
