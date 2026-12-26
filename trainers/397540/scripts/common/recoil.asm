[ENABLE]
aobscanmodule(bl3_recoil_site,Borderlands3.exe,F3 0F 10 0F F3 0F 58 8B ?? ?? 00 00 F3 0F 11 ?? ?? ?? 00 00 F3 0F 10 47 04 F3 0F 58 ?? ?? ?? 00 00)
assert(bl3_recoil_site,F3 0F 10 0F F3 0F 58 8B ?? ?? 00 00)
alloc(bl3_recoil_mem,0x1000,bl3_recoil_site)
label(bl3_recoil_at_1f)
label(bl3_recoil_return)
label(bl3_recoil_saved)
label(bl3_no_recoil)
label(bl3_weapon_fired)

bl3_recoil_mem:
  mov dword ptr [bl3_weapon_fired],1
  cmp dword ptr [bl3_no_recoil],1
  jne bl3_recoil_at_1f
  xorps xmm1,xmm1
  movss dword ptr [rdi],xmm1
  movss dword ptr [rdi+4],xmm1

bl3_recoil_at_1f:
  movss xmm1,dword ptr [rdi]
  db F3 0F 58 8B // addss xmm1, dword ptr [rbx] <s1>
  readmem(bl3_recoil_site+0x8,2)
  db 00 00
  jmp bl3_recoil_return

bl3_recoil_saved:
  readmem(bl3_recoil_site,12)

align 0x10
bl3_no_recoil:
  dd 0

bl3_weapon_fired:
  dq 0

bl3_recoil_site:
  jmp bl3_recoil_mem
  nop 0x7
bl3_recoil_return:

registersymbol(bl3_recoil_site)
registersymbol(bl3_recoil_saved)
registersymbol(bl3_no_recoil)
registersymbol(bl3_weapon_fired)

[DISABLE]
bl3_recoil_site:
  readmem(bl3_recoil_saved,12)

unregistersymbol(bl3_weapon_fired)
unregistersymbol(bl3_no_recoil)
unregistersymbol(bl3_recoil_saved)
unregistersymbol(bl3_recoil_site)
dealloc(bl3_recoil_mem)
