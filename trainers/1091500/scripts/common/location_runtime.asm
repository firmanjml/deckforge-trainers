[ENABLE]
aobscanmodule(cp_location_scan,Cyberpunk2077.exe,0F 28 ?? 24 ?? 0F 11 80 ?? ?? 00 00 ?? 8B ?? ?? 8B ?? ?? ?? 00 00 E8)
aobscanregion(cp_location_site,cp_location_scan+0x5,cp_location_scan+0xB,0F 11 80 ?? ?? 00 00)
assert(cp_location_site,0F 11 80 ?? ?? 00 00)
alloc(cp_location_mem,0x1000,cp_location_site)
label(cp_location_return)
label(cp_location_saved)
label(cp_location_code)
label(cp_player_location)

cp_location_mem:
  push rdx
  db 48 8D 90 // lea rdx,[rax+s1]
  readmem(cp_location_scan+0x8,4)
  mov [cp_player_location],rdx

cp_location_code:
  movups [rdx],xmm0
  pop rdx
  jmp cp_location_return

align 0x10
cp_player_location:
  dq 0

cp_location_saved:
  readmem(cp_location_site,7)

cp_location_site:
  jmp cp_location_mem
  nop 0x2
cp_location_return:
registersymbol(cp_location_site)
registersymbol(cp_location_saved)
registersymbol(cp_player_location)

[DISABLE]
cp_location_site:
  readmem(cp_location_saved,7)
unregistersymbol(cp_player_location)
unregistersymbol(cp_location_saved)
unregistersymbol(cp_location_site)
dealloc(cp_location_mem)
