[ENABLE]
aobscanmodule(sht_interact_range_scan,Townfall-Win64-Shipping.exe,F2 0F 58 ?? 0F 5A C1 66 0F 2F D8 0F 87 ?? ?? 00 00 ?? 8B ?? 04 ?? 85 ?? 0F 84 ?? ?? 00 00)
aobscanregion(sht_interact_range_site,sht_interact_range_scan+0x4,sht_interact_range_scan+0xA,0F 5A C1 66 0F 2F D8)
assert(sht_interact_range_site,0F 5A C1 66 0F 2F D8)
alloc(sht_interact_range_mem,0x1000,sht_interact_range_site)
label(sht_interact_range_code)
label(sht_interact_range_return)
label(sht_interact_range_saved)
label(sht_interact_range_squared)
label(sht_highlight_interactables)
aobscanmodule(sht_interact_check_site,Townfall-Win64-Shipping.exe,45 0F 2F A6 ?? ?? 00 00 0F 83 ?? ?? 00 00 84 C0 0F 84 ?? ?? 00 00)
assert(sht_interact_check_site,45 0F 2F A6 ?? ?? 00 00)
alloc(sht_interact_check_mem,0x1000,sht_interact_check_site)
label(sht_interact_check_code)
label(sht_interact_check_end)
label(sht_interact_check_return)
label(sht_interact_check_saved)
label(sht_interact_distance)

sht_interact_range_mem:
  cmp dword ptr [sht_highlight_interactables],1
  jne sht_interact_range_code
  movss xmm1,dword ptr [sht_interact_range_squared]

sht_interact_range_code:
  readmem(sht_interact_range_site,7)
  jmp sht_interact_range_return

sht_interact_range_saved:
  readmem(sht_interact_range_site,7)

align 0x10
sht_interact_range_squared:
  dd 0x4C3AEB90

sht_highlight_interactables:
  dd 0


sht_interact_check_mem:
  cmp dword ptr [sht_highlight_interactables],1
  jne sht_interact_check_code
  comiss xmm12,dword ptr [sht_interact_distance]
  jmp sht_interact_check_end

sht_interact_check_code:
  readmem(sht_interact_check_site,8)

sht_interact_check_end:
  jmp sht_interact_check_return

sht_interact_check_saved:
  readmem(sht_interact_check_site,8)

align 0x10
sht_interact_distance:
  dd 0x45DAC000

sht_interact_range_site:
  jmp sht_interact_range_mem
  nop 0x2
sht_interact_range_return:

sht_interact_check_site:
  jmp sht_interact_check_mem
  nop 0x3
sht_interact_check_return:

registersymbol(sht_interact_range_site)
registersymbol(sht_interact_range_saved)
registersymbol(sht_highlight_interactables)
registersymbol(sht_interact_check_site)
registersymbol(sht_interact_check_saved)

[DISABLE]
sht_interact_range_site:
  readmem(sht_interact_range_saved,7)

sht_interact_check_site:
  readmem(sht_interact_check_saved,8)

unregistersymbol(sht_highlight_interactables)
unregistersymbol(sht_interact_range_saved)
unregistersymbol(sht_interact_range_site)
unregistersymbol(sht_interact_check_saved)
unregistersymbol(sht_interact_check_site)
dealloc(sht_interact_range_mem)
dealloc(sht_interact_check_mem)
