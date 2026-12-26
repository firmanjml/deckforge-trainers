[ENABLE]
aobscanmodule(bl3_infinite_grenades_site,Borderlands3.exe,0F 28 C8 48 8B CE E8 ?? ?? ?? ?? B2 01 EB ?? ?? ?? 48 ?? ?? E8)
assert(bl3_infinite_grenades_site,0F 28 C8 48 8B CE)
alloc(bl3_infinite_grenades_mem,0x1000,bl3_infinite_grenades_site)
label(bl3_infinite_grenades_return)

bl3_infinite_grenades_mem:
  mov ecx,0x270f
  cvtsi2ss xmm0,ecx
  movaps xmm1,xmm0
  mov rcx,rsi
  jmp bl3_infinite_grenades_return

bl3_infinite_grenades_site:
  jmp bl3_infinite_grenades_mem
  nop 0x1
bl3_infinite_grenades_return:

registersymbol(bl3_infinite_grenades_site)

[DISABLE]
bl3_infinite_grenades_site:
  db 0F 28 C8 48 8B CE

unregistersymbol(bl3_infinite_grenades_site)
dealloc(bl3_infinite_grenades_mem)
