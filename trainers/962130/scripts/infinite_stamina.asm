[ENABLE]
aobscanmodule(grd_infinite_stamina_scan,Maine-Win64-Shipping.exe,F3 0F 58 ?? ?? ?? 00 00 0F 57 FF 0F 2F F7 73 ?? 0F 57 ?? EB ?? F3 0F 5D)
aobscanregion(grd_infinite_stamina_site,grd_infinite_stamina_scan+0x8,grd_infinite_stamina_scan+0xD,0F 57 FF 0F 2F F7)
assert(grd_infinite_stamina_site,0F 57 FF 0F 2F F7)
alloc(grd_infinite_stamina_mem,0x1000,grd_infinite_stamina_site)
label(grd_infinite_stamina_return)

grd_infinite_stamina_mem:
  push 0x461c4000
  movss xmm6,dword ptr [rsp]
  add rsp,8
  xorps xmm7,xmm7
  comiss xmm6,xmm7
  jmp grd_infinite_stamina_return

grd_infinite_stamina_site:
  jmp grd_infinite_stamina_mem
  nop 0x1
grd_infinite_stamina_return:

registersymbol(grd_infinite_stamina_site)

[DISABLE]
grd_infinite_stamina_site:
  db 0F 57 FF 0F 2F F7

unregistersymbol(grd_infinite_stamina_site)
dealloc(grd_infinite_stamina_mem)
