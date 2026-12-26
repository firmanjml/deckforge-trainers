[ENABLE]
aobscanmodule(bs1_super_speed_site,BioshockHD.exe,D9 87 F8 04 00 00 D9 5C 24 ?? D9 45 ?? D9 5C)
assert(bs1_super_speed_site,D9 87 F8 04 00 00)
alloc(bs1_super_speed_mem,0x1000,bs1_super_speed_site)
label(bs1_super_speed_at_13)
label(bs1_super_speed_return)

bs1_super_speed_mem:
  cmp byte ptr [edi+0x614],1
  jne bs1_super_speed_at_13
  mov dword ptr [edi+0x4f8],0x449c4000

bs1_super_speed_at_13:
  fld dword ptr [edi+0x4f8]
  jmp bs1_super_speed_return

bs1_super_speed_site:
  jmp bs1_super_speed_mem
  nop 0x1
bs1_super_speed_return:

registersymbol(bs1_super_speed_site)

[DISABLE]
bs1_super_speed_site:
  db D9 87 F8 04 00 00

unregistersymbol(bs1_super_speed_site)
dealloc(bs1_super_speed_mem)
