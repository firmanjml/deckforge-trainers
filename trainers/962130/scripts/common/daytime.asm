[ENABLE]
aobscanmodule(grd_daytime_site,Maine-Win64-Shipping.exe,F2 0F 58 83 ?? ?? 00 00 F2 0F 11 83 ?? ?? 00 00 E8 ?? ?? ?? ?? 8B ?? ?? ?? 00 00 48 8B ?? E8 ?? ?? ?? ?? 48 8B ?? E8 ?? ?? ?? ?? 83 F8 03)
assert(grd_daytime_site,F2 0F 58 83 ?? ?? 00 00)
alloc(grd_daytime_mem,0x1000,grd_daytime_site)
label(grd_daytime_at_d)
label(grd_daytime_at_40)
label(grd_daytime_end)
label(grd_daytime_return)
label(grd_daytime_saved)
label(grd_freeze_daytime)
label(grd_daytime_step)
label(grd_daytime_zero)

grd_daytime_mem:
  cmp dword ptr [grd_freeze_daytime],1
  jne grd_daytime_at_d
  xorpd xmm0,xmm0

grd_daytime_at_d:
  db F2 0F 58 83 // addsd xmm0, qword ptr [rbx] <s1>
  readmem(grd_daytime_site+0x4,2)
  db 00 00
  cmp dword ptr [grd_daytime_step],0
  je grd_daytime_end
  cvtsd2ss xmm0,xmm0
  addss xmm0,dword ptr [grd_daytime_step]
  mov dword ptr [grd_daytime_step],0
  comiss xmm0,dword ptr [grd_daytime_zero]
  jae grd_daytime_at_40
  xorps xmm0,xmm0

grd_daytime_at_40:
  cvtss2sd xmm0,xmm0

grd_daytime_end:
  jmp grd_daytime_return

grd_daytime_saved:
  readmem(grd_daytime_site,8)

align 0x10
grd_freeze_daytime:
  dd 0

grd_daytime_step:
  dd 0

grd_daytime_zero:
  dq 0

grd_daytime_site:
  jmp grd_daytime_mem
  nop 0x3
grd_daytime_return:

registersymbol(grd_daytime_site)
registersymbol(grd_daytime_saved)
registersymbol(grd_freeze_daytime)
registersymbol(grd_daytime_step)
registersymbol(grd_daytime_zero)

[DISABLE]
grd_daytime_site:
  readmem(grd_daytime_saved,8)

unregistersymbol(grd_daytime_zero)
unregistersymbol(grd_daytime_step)
unregistersymbol(grd_freeze_daytime)
unregistersymbol(grd_daytime_saved)
unregistersymbol(grd_daytime_site)
dealloc(grd_daytime_mem)
