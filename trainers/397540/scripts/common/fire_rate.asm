[ENABLE]
aobscanmodule(bl3_fire_rate_site,Borderlands3.exe,F3 0F 5E B3 ?? ?? 00 00 0F 28 C6 0F 28 ?? 24 ?? 48 83 C4 ?? ?? C3)
assert(bl3_fire_rate_site,F3 0F 5E B3 ?? ?? 00 00)
alloc(bl3_fire_rate_mem,0x1000,bl3_fire_rate_site)
label(bl3_fire_rate_at_26)
label(bl3_fire_rate_at_3f)
label(bl3_fire_rate_at_47)
label(bl3_fire_rate_return)
label(bl3_fire_rate_saved)
label(bl3_rapid_fire)
label(bl3_weapon)

bl3_fire_rate_mem:
  push rax
  cmp dword ptr [bl3_rapid_fire],1
  jne bl3_fire_rate_at_3f
  mov rax,bl3_weapon_fired
  cmp dword ptr [rax],1
  jne bl3_fire_rate_at_26
  mov qword ptr [bl3_weapon],rbx
  mov dword ptr [rax],0

bl3_fire_rate_at_26:
  cmp rbx,qword ptr [bl3_weapon]
  jne bl3_fire_rate_at_3f
  push 0x3ca3d70a
  movss xmm6,dword ptr [rsp]
  add rsp,8
  jmp bl3_fire_rate_at_47

bl3_fire_rate_at_3f:
  db F3 0F 5E B3 // divss xmm6, dword ptr [rbx] <s1>
  readmem(bl3_fire_rate_site+0x4,2)
  db 00 00

bl3_fire_rate_at_47:
  pop rax
  jmp bl3_fire_rate_return

bl3_fire_rate_saved:
  readmem(bl3_fire_rate_site,8)

align 0x10
bl3_rapid_fire:
  dd 0

bl3_weapon:
  dq 0

bl3_fire_rate_site:
  jmp bl3_fire_rate_mem
  nop 0x3
bl3_fire_rate_return:

registersymbol(bl3_fire_rate_site)
registersymbol(bl3_fire_rate_saved)
registersymbol(bl3_rapid_fire)
registersymbol(bl3_weapon)

[DISABLE]
bl3_fire_rate_site:
  readmem(bl3_fire_rate_saved,8)

unregistersymbol(bl3_weapon)
unregistersymbol(bl3_rapid_fire)
unregistersymbol(bl3_fire_rate_saved)
unregistersymbol(bl3_fire_rate_site)
dealloc(bl3_fire_rate_mem)
