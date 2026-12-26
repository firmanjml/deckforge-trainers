[ENABLE]
aobscanmodule(doom_infinite_dash_site,DOOMEternalx64vk.exe,F3 0F 2C C0 48 63 C8 48 29 ?? ?? ?? 00 00 48 83 ?? ?? ?? 00 00 00 7F ?? ?? ?? ?? ?? ?? ?? FF)
assert(doom_infinite_dash_site,F3 0F 2C C0 48 63 C8)
alloc(doom_infinite_dash_mem,0x1000,doom_infinite_dash_site)
label(doom_infinite_dash_return)

doom_infinite_dash_mem:
  mov rcx,0x3b9ac9ff
  jmp doom_infinite_dash_return

doom_infinite_dash_site:
  jmp doom_infinite_dash_mem
  nop 0x2
doom_infinite_dash_return:

registersymbol(doom_infinite_dash_site)

[DISABLE]
doom_infinite_dash_site:
  db F3 0F 2C C0 48 63 C8

unregistersymbol(doom_infinite_dash_site)
dealloc(doom_infinite_dash_mem)
