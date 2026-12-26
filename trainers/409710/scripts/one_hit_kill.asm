[ENABLE]
aobscanmodule(bs1_one_hit_kill_site,BioshockHD.exe,D9 86 7C 05 00 00 F3 0F 10 ?? ?? ?? ?? ?? D8 65 08)
assert(bs1_one_hit_kill_site,D9 86 7C 05 00 00)
alloc(bs1_one_hit_kill_mem,0x1000,bs1_one_hit_kill_site)
label(bs1_one_hit_kill_at_16)
label(bs1_one_hit_kill_return)

bs1_one_hit_kill_mem:
  cmp byte ptr [esi+0x614],1
  je bs1_one_hit_kill_at_16
  cmp dword ptr [ebp+8],0
  jle bs1_one_hit_kill_at_16
  mov dword ptr [ebp+8],0x4b18967f

bs1_one_hit_kill_at_16:
  fld dword ptr [esi+0x57c]
  jmp bs1_one_hit_kill_return

bs1_one_hit_kill_site:
  jmp bs1_one_hit_kill_mem
  nop 0x1
bs1_one_hit_kill_return:

registersymbol(bs1_one_hit_kill_site)

[DISABLE]
bs1_one_hit_kill_site:
  db D9 86 7C 05 00 00

unregistersymbol(bs1_one_hit_kill_site)
dealloc(bs1_one_hit_kill_mem)
