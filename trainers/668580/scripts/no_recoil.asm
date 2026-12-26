[ENABLE]
aobscanmodule(ah_no_recoil_scan,AtomicHeart-Win64-Shipping.exe,F3 0F 11 ?? ?? ?? 00 00 48 8D 8B ?? ?? 00 00 E8 ?? ?? ?? ?? 84 C0 0F 84 ?? ?? 00 00 ?? 8D ?? ?? ?? 00 00 E8)
aobscanregion(ah_no_recoil_site,ah_no_recoil_scan+0x8,ah_no_recoil_scan+0xE,48 8D 8B ?? ?? 00 00)
assert(ah_no_recoil_site,48 8D 8B ?? ?? 00 00)
alloc(ah_no_recoil_mem,0x1000,ah_no_recoil_site)
label(ah_no_recoil_return)
label(ah_no_recoil_saved)
label(ah_no_recoil_code)

ah_no_recoil_mem:
  db 48 8D 8B // lea rcx,[rbx+s1]
  readmem(ah_no_recoil_scan+0xB,4)
  mov dword ptr [rcx+0x10],0x0
  mov dword ptr [rcx+0x14],0x0
  mov dword ptr [rcx+0x18],0x0
  mov dword ptr [rcx+0x1C],0x0

ah_no_recoil_code:
  jmp ah_no_recoil_return

ah_no_recoil_saved:
  readmem(ah_no_recoil_site,7)

ah_no_recoil_site:
  jmp ah_no_recoil_mem
  nop 0x2
ah_no_recoil_return:
registersymbol(ah_no_recoil_site)
registersymbol(ah_no_recoil_saved)

[DISABLE]
ah_no_recoil_site:
  readmem(ah_no_recoil_saved,7)
unregistersymbol(ah_no_recoil_saved)
unregistersymbol(ah_no_recoil_site)
dealloc(ah_no_recoil_mem)
