[ENABLE]
aobscanmodule(doom_infinite_extra_lives_site,DOOMEternalx64vk.exe,8D 50 FF FF 93 ?? ?? 00 00 48 8D ?? ?? ?? 00 00 8B)
assert(doom_infinite_extra_lives_site,8D 50 FF FF 93 ?? ?? 00 00)
alloc(doom_infinite_extra_lives_mem,0x1000,doom_infinite_extra_lives_site)
label(doom_infinite_extra_lives_return)
label(doom_infinite_extra_lives_saved)

doom_infinite_extra_lives_mem:
  mov edx,0x63
  db FF 93 // call qword ptr [rbx] <s1>
  readmem(doom_infinite_extra_lives_site+0x5,2)
  db 00 00
  jmp doom_infinite_extra_lives_return

doom_infinite_extra_lives_saved:
  readmem(doom_infinite_extra_lives_site,9)

doom_infinite_extra_lives_site:
  jmp doom_infinite_extra_lives_mem
  nop 0x4
doom_infinite_extra_lives_return:

registersymbol(doom_infinite_extra_lives_site)
registersymbol(doom_infinite_extra_lives_saved)

[DISABLE]
doom_infinite_extra_lives_site:
  readmem(doom_infinite_extra_lives_saved,9)

unregistersymbol(doom_infinite_extra_lives_saved)
unregistersymbol(doom_infinite_extra_lives_site)
dealloc(doom_infinite_extra_lives_mem)
