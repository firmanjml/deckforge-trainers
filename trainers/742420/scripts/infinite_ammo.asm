[ENABLE]
aobscanmodule(sr_infinite_ammo_site,SaintsRow_DX12.exe,0F 10 41 08 0F 11 45 ?? EB ?? ?? 8B ?? ?? ?? 8B ?? 24 ?? ?? 8B)
assert(sr_infinite_ammo_site,0F 10 41 08 0F 11 45 ??)
alloc(sr_infinite_ammo_mem,0x1000,sr_infinite_ammo_site)
label(sr_infinite_ammo_at_22)
label(sr_infinite_ammo_at_37)
label(sr_infinite_ammo_at_3e)
label(sr_infinite_ammo_return)
label(sr_infinite_ammo_saved)

sr_infinite_ammo_mem:
  push rax
  mov eax,dword ptr [rcx+8]
  cmp eax,1
  jle sr_infinite_ammo_at_3e
  cmp eax,9
  jg sr_infinite_ammo_at_22
  mov dword ptr [rcx+8],9
  jmp sr_infinite_ammo_at_3e

sr_infinite_ammo_at_22:
  cmp eax,0x63
  jg sr_infinite_ammo_at_37
  mov dword ptr [rcx+8],0x63
  jmp sr_infinite_ammo_at_3e

sr_infinite_ammo_at_37:
  mov dword ptr [rcx+8],0x3e7

sr_infinite_ammo_at_3e:
  pop rax
  movups xmm0,[rcx+8]
  db 0F 11 45 // movups xmmword ptr [rbp], xmm0 <s1>
  readmem(sr_infinite_ammo_site+0x7,1)
  jmp sr_infinite_ammo_return

sr_infinite_ammo_saved:
  readmem(sr_infinite_ammo_site,8)

sr_infinite_ammo_site:
  jmp sr_infinite_ammo_mem
  nop 0x3
sr_infinite_ammo_return:

registersymbol(sr_infinite_ammo_site)
registersymbol(sr_infinite_ammo_saved)

[DISABLE]
sr_infinite_ammo_site:
  readmem(sr_infinite_ammo_saved,8)

unregistersymbol(sr_infinite_ammo_saved)
unregistersymbol(sr_infinite_ammo_site)
dealloc(sr_infinite_ammo_mem)
