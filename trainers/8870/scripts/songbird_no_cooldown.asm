[ENABLE]
aobscanmodule(bsi_songbird_no_cooldown_site,BioShockInfinite.exe,F3 0F 11 86 8C 00 00 00 8B CE 72 ?? E8)
assert(bsi_songbird_no_cooldown_site,F3 0F 11 86 8C 00 00 00)
alloc(bsi_songbird_no_cooldown_mem,0x1000,bsi_songbird_no_cooldown_site)
label(bsi_songbird_no_cooldown_return)

bsi_songbird_no_cooldown_mem:
  mov dword ptr [esi+0x8c],0x42c60000
  jmp bsi_songbird_no_cooldown_return

bsi_songbird_no_cooldown_site:
  jmp bsi_songbird_no_cooldown_mem
  nop 0x3
bsi_songbird_no_cooldown_return:

registersymbol(bsi_songbird_no_cooldown_site)

[DISABLE]
bsi_songbird_no_cooldown_site:
  db F3 0F 11 86 8C 00 00 00

unregistersymbol(bsi_songbird_no_cooldown_site)
dealloc(bsi_songbird_no_cooldown_mem)
