[ENABLE]
aobscanmodule(bsi_one_hit_kill_site,BioShockInfinite.exe,F3 0F 11 87 FC 25 00 00 E8 ?? ?? ?? ?? 8B)
assert(bsi_one_hit_kill_site,F3 0F 11 87 FC 25 00 00)
alloc(bsi_one_hit_kill_mem,0x1000,bsi_one_hit_kill_site)
label(bsi_one_hit_kill_at_15)
label(bsi_one_hit_kill_return)

bsi_one_hit_kill_mem:
  cmp byte ptr [edi+0x12af],1
  je bsi_one_hit_kill_at_15
  comiss xmm0,dword ptr [edi+0x25fc]
  jae bsi_one_hit_kill_at_15
  xorps xmm0,xmm0

bsi_one_hit_kill_at_15:
  movss dword ptr [edi+0x25fc],xmm0
  jmp bsi_one_hit_kill_return

bsi_one_hit_kill_site:
  jmp bsi_one_hit_kill_mem
  nop 0x3
bsi_one_hit_kill_return:

registersymbol(bsi_one_hit_kill_site)

[DISABLE]
bsi_one_hit_kill_site:
  db F3 0F 11 87 FC 25 00 00

unregistersymbol(bsi_one_hit_kill_site)
dealloc(bsi_one_hit_kill_mem)
