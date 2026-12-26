[ENABLE]
aobscanmodule(sht_fov_site,Townfall-Win64-Shipping.exe,F3 0F 10 81 ?? ?? 00 00 0F 2F ?? ?? ?? ?? ?? 77 ?? ?? 8B ?? FF 90 ?? ?? 00 00 F3 0F 10)
assert(sht_fov_site,F3 0F 10 81 ?? ?? 00 00)
alloc(sht_fov_mem,0x1000,sht_fov_site)
label(sht_fov_code)
label(sht_fov_end)
label(sht_fov_return)
label(sht_fov_saved)
label(sht_fov_degrees)

sht_fov_mem:
  cmp dword ptr [sht_fov_degrees],0
  jle sht_fov_code
  movss xmm0,dword ptr [sht_fov_degrees]
  jmp sht_fov_end

sht_fov_code:
  readmem(sht_fov_site,8)

sht_fov_end:
  jmp sht_fov_return

sht_fov_saved:
  readmem(sht_fov_site,8)

align 0x10
sht_fov_degrees:
  dd 0

sht_fov_site:
  jmp sht_fov_mem
  nop 0x3
sht_fov_return:

registersymbol(sht_fov_site)
registersymbol(sht_fov_saved)
registersymbol(sht_fov_degrees)

[DISABLE]
sht_fov_site:
  readmem(sht_fov_saved,8)

unregistersymbol(sht_fov_degrees)
unregistersymbol(sht_fov_saved)
unregistersymbol(sht_fov_site)
dealloc(sht_fov_mem)
