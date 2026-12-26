[ENABLE]
aobscanmodule(sht_location_scan,Townfall-Win64-Shipping.exe,0F 84 ?? ?? 00 00 0F 10 ?? ?? 0F 10 ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? 66 41 0F 5C 88 ?? ?? 00 00)
aobscanregion(sht_location_site,sht_location_scan+0x16,sht_location_scan+0x1E,66 41 0F 5C 88 ?? ?? 00 00)
assert(sht_location_site,66 41 0F 5C 88 ?? ?? 00 00)
alloc(sht_location_mem,0x1000,sht_location_site)
label(sht_location_code)
label(sht_location_return)
label(sht_location_saved)

sht_location_mem:
  push rax
  mov rax,[sht_player_pawn]
  test rax,rax
  je sht_location_code
  cmp [r8+0x20],rax
  jne sht_location_code
  db 49 8D 80 // lea rax,[r8+height offset]
  readmem(sht_location_site+0x5,4)
  sub rax,0x10
  mov [sht_player_location],rax

sht_location_code:
  pop rax
  readmem(sht_location_site,9)
  jmp sht_location_return

sht_location_saved:
  readmem(sht_location_site,9)

sht_location_site:
  jmp sht_location_mem
  nop 0x4
sht_location_return:

registersymbol(sht_location_site)
registersymbol(sht_location_saved)

[DISABLE]
sht_location_site:
  readmem(sht_location_saved,9)

unregistersymbol(sht_location_saved)
unregistersymbol(sht_location_site)
dealloc(sht_location_mem)
