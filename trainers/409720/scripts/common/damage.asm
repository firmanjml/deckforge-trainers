[ENABLE]
aobscanmodule(bs2_damage_site,Bioshock2HD.exe,D9 87 DC 05 00 00 F3 0F 10 ?? ?? ?? 00 00 D8 65 08)
assert(bs2_damage_site,D9 87 DC 05 00 00)
alloc(bs2_damage_mem,0x1000,bs2_damage_site)
label(bs2_damage_at_1e)
label(bs2_damage_return)
label(bs2_one_hit_kill)

bs2_damage_mem:
  cmp dword ptr [bs2_player],edi
  je bs2_damage_at_1e
  cmp dword ptr [bs2_one_hit_kill],1
  jne bs2_damage_at_1e
  cmp dword ptr [ebp+8],0
  jle bs2_damage_at_1e
  mov dword ptr [ebp+8],0x4b18967f

bs2_damage_at_1e:
  fld dword ptr [edi+0x5dc]
  jmp bs2_damage_return

align 0x10
bs2_one_hit_kill:
  dd 0

bs2_damage_site:
  jmp bs2_damage_mem
  nop 0x1
bs2_damage_return:

registersymbol(bs2_damage_site)
registersymbol(bs2_one_hit_kill)

[DISABLE]
bs2_damage_site:
  db D9 87 DC 05 00 00

unregistersymbol(bs2_one_hit_kill)
unregistersymbol(bs2_damage_site)
dealloc(bs2_damage_mem)
