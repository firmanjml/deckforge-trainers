[ENABLE]
aobscanmodule(ac4_damage_site,AC4BFSP.exe,0F BF 41 5C C3 CC CC CC)
assert(ac4_damage_site,0F BF 41 5C C3)
alloc(ac4_damage_mem,0x1000,ac4_damage_site)
label(ac4_damage_at_1e)
label(ac4_damage_return)
label(ac4_one_hit_kill)

ac4_damage_mem:
  cmp dword ptr [ac4_player],ecx
  je ac4_damage_at_1e
  cmp dword ptr [ac4_one_hit_kill],1
  jne ac4_damage_at_1e
  cmp word ptr [ecx+0x5c],2
  jle ac4_damage_at_1e
  mov word ptr [ecx+0x5c],1

ac4_damage_at_1e:
  movsx eax,word ptr [ecx+0x5c]
  ret
  jmp ac4_damage_return

align 0x10
ac4_one_hit_kill:
  dd 0

ac4_damage_site:
  jmp ac4_damage_mem
ac4_damage_return:

registersymbol(ac4_damage_site)
registersymbol(ac4_one_hit_kill)

[DISABLE]
ac4_damage_site:
  db 0F BF 41 5C C3

unregistersymbol(ac4_one_hit_kill)
unregistersymbol(ac4_damage_site)
dealloc(ac4_damage_mem)
