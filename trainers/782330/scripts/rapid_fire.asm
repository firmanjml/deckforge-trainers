[ENABLE]
aobscanmodule(doom_rapid_fire_site,DOOMEternalx64vk.exe,48 8B 9E ?? ?? 00 00 48 8D ?? ?? ?? 00 00 E8 ?? ?? ?? ?? 48 8B ?? E8)
assert(doom_rapid_fire_site,48 8B 9E ?? ?? 00 00)
alloc(doom_rapid_fire_mem,0x1000,doom_rapid_fire_site)
label(doom_rapid_fire_at_35)
label(doom_rapid_fire_return)
label(doom_rapid_fire_saved)

doom_rapid_fire_mem:
  db 48 8B 9E // mov rbx, qword ptr [rsi] <s1>
  readmem(doom_rapid_fire_site+0x3,2)
  db 00 00
  push rax
  push rdx
  mov rax,qword ptr [rsi+8]
  test rax,rax
  je doom_rapid_fire_at_35
  mov rdx,0x702f6e6f70616577
  cmp qword ptr [rax],rdx
  jne doom_rapid_fire_at_35
  cmp dword ptr [rax+8],0x6579616c
  jne doom_rapid_fire_at_35
  cmp word ptr [rax+0xc],0x2f72
  jne doom_rapid_fire_at_35
  shr rbx,1

doom_rapid_fire_at_35:
  pop rdx
  pop rax
  jmp doom_rapid_fire_return

doom_rapid_fire_saved:
  readmem(doom_rapid_fire_site,7)

doom_rapid_fire_site:
  jmp doom_rapid_fire_mem
  nop 0x2
doom_rapid_fire_return:

registersymbol(doom_rapid_fire_site)
registersymbol(doom_rapid_fire_saved)

[DISABLE]
doom_rapid_fire_site:
  readmem(doom_rapid_fire_saved,7)

unregistersymbol(doom_rapid_fire_saved)
unregistersymbol(doom_rapid_fire_site)
dealloc(doom_rapid_fire_mem)
