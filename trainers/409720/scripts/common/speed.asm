[ENABLE]
aobscanmodule(bs2_speed_site,Bioshock2HD.exe,D9 87 20 05 00 00 D9 5C 24 ?? D9 ?? ?? D9)
assert(bs2_speed_site,D9 87 20 05 00 00)
alloc(bs2_speed_mem,0x1000,bs2_speed_site)
label(bs2_speed_at_1b)
label(bs2_speed_return)
label(bs2_super_speed)

bs2_speed_mem:
  cmp dword ptr [bs2_player],edi
  jne bs2_speed_at_1b
  cmp dword ptr [bs2_super_speed],1
  jne bs2_speed_at_1b
  mov dword ptr [edi+0x520],0x449c4000

bs2_speed_at_1b:
  fld dword ptr [edi+0x520]
  jmp bs2_speed_return

align 0x10
bs2_super_speed:
  dd 0

bs2_speed_site:
  jmp bs2_speed_mem
  nop 0x1
bs2_speed_return:

registersymbol(bs2_speed_site)
registersymbol(bs2_super_speed)

[DISABLE]
bs2_speed_site:
  db D9 87 20 05 00 00

unregistersymbol(bs2_super_speed)
unregistersymbol(bs2_speed_site)
dealloc(bs2_speed_mem)
