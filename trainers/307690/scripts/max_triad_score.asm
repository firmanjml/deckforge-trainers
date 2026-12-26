[ENABLE]
aobscanmodule(sd_max_triad_score_site,SDHDShip.exe,01 B8 3C 05 00 00 80 3D ?? ?? ?? ?? 00 74 ?? 8B ?? ?? ?? ?? ?? ?? 8D ?? ?? ?? ?? ?? A8)
assert(sd_max_triad_score_site,01 B8 3C 05 00 00)
alloc(sd_max_triad_score_mem,0x1000,sd_max_triad_score_site)
label(sd_max_triad_score_return)
label(sd_max_triad_score_code)

sd_max_triad_score_mem:

sd_max_triad_score_code:
  mov dword ptr [rax+0x53C],#999999
  mov edi,#9999
  jmp sd_max_triad_score_return

sd_max_triad_score_site:
  jmp sd_max_triad_score_mem
  nop 0x1
sd_max_triad_score_return:
registersymbol(sd_max_triad_score_site)

[DISABLE]
sd_max_triad_score_site:
  db 01 B8 3C 05 00 00
unregistersymbol(sd_max_triad_score_site)
dealloc(sd_max_triad_score_mem)
