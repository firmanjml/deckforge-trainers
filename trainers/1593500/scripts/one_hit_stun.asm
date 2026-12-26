[ENABLE]
aobscanmodule(gow_one_hit_stun_site,GoW.exe,F3 0F 59 C6 0F 57 C9 0F 2E C1 74)
assert(gow_one_hit_stun_site,F3 0F 59 C6 0F 57 C9)
alloc(gow_one_hit_stun_mem,0x1000,gow_one_hit_stun_site)
label(gow_one_hit_stun_code)
label(gow_one_hit_stun_return)
label(gow_one_hit_stun_saved)
label(gow_stun_amount)

gow_one_hit_stun_mem:
  xorps xmm1,xmm1
  comiss xmm0,xmm1
  jbe gow_one_hit_stun_code
  movss xmm0,dword ptr [gow_stun_amount]

gow_one_hit_stun_code:
  readmem(gow_one_hit_stun_site,7)
  jmp gow_one_hit_stun_return

gow_one_hit_stun_saved:
  readmem(gow_one_hit_stun_site,7)

align 0x10
gow_stun_amount:
  dd 0x49742400

gow_one_hit_stun_site:
  jmp gow_one_hit_stun_mem
  nop 0x2
gow_one_hit_stun_return:

registersymbol(gow_one_hit_stun_site)
registersymbol(gow_one_hit_stun_saved)

[DISABLE]
gow_one_hit_stun_site:
  readmem(gow_one_hit_stun_saved,7)

unregistersymbol(gow_one_hit_stun_saved)
unregistersymbol(gow_one_hit_stun_site)
dealloc(gow_one_hit_stun_mem)
