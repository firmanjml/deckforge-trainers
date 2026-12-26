[ENABLE]
aobscanmodule(doom_infinite_ammo_site,DOOMEternalx64vk.exe,03 7B 40 89 7B 40 8B ?? 8B ?? 40 ?? ?? 74)
assert(doom_infinite_ammo_site,03 7B 40 89 7B 40)
alloc(doom_infinite_ammo_mem,0x1000,doom_infinite_ammo_site)
label(doom_infinite_ammo_at_a)
label(doom_infinite_ammo_return)

doom_infinite_ammo_mem:
  cmp edi,0
  jge doom_infinite_ammo_at_a
  mov edi,0x270f

doom_infinite_ammo_at_a:
  add edi,dword ptr [rbx+0x40]
  mov dword ptr [rbx+0x40],edi
  jmp doom_infinite_ammo_return

doom_infinite_ammo_site:
  jmp doom_infinite_ammo_mem
  nop 0x1
doom_infinite_ammo_return:

registersymbol(doom_infinite_ammo_site)

[DISABLE]
doom_infinite_ammo_site:
  db 03 7B 40 89 7B 40

unregistersymbol(doom_infinite_ammo_site)
dealloc(doom_infinite_ammo_mem)
