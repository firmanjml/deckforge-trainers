[ENABLE]
aobscanmodule(bl4_instant_reload_hook_scan,Borderlands4.exe,48 ?? ?? E8 ?? ?? ?? ?? 8B 86 ?? ?? 00 00 85 ?? 7E ?? 0F B6 ?? ?? ?? 00 00 39)
aobscanregion(bl4_instant_reload_hook_site,bl4_instant_reload_hook_scan+0x8,bl4_instant_reload_hook_scan+0xD,8B 86 ?? ?? 00 00)
assert(bl4_instant_reload_hook_site,8B 86 ?? ?? 00 00)
alloc(bl4_instant_reload_hook_mem,0x1000,bl4_instant_reload_hook_site)
label(bl4_instant_reload_hook_return)
label(bl4_instant_reload_hook_saved)
label(bl4_instant_reload_hook_code)
label(bl4_instant_reload)
label(bl4_instant_reload_hook_min_value)

bl4_instant_reload_hook_mem:
  db 8B 86 // mov eax,[rsi+s1]
  readmem(bl4_instant_reload_hook_scan+0xA,4)
  cmp dword ptr [bl4_instant_reload],0x1
  jne bl4_instant_reload_hook_code
  movss xmm0,[bl4_instant_reload_hook_min_value]
  xor eax,eax

bl4_instant_reload_hook_code:
  jmp bl4_instant_reload_hook_return

align 0x10
bl4_instant_reload:
  dd 0

align 0x10
bl4_instant_reload_hook_min_value:
  dd (float)0.05

bl4_instant_reload_hook_saved:
  readmem(bl4_instant_reload_hook_site,6)

bl4_instant_reload_hook_site:
  jmp bl4_instant_reload_hook_mem
  nop 0x1
bl4_instant_reload_hook_return:
registersymbol(bl4_instant_reload_hook_site)
registersymbol(bl4_instant_reload_hook_saved)
registersymbol(bl4_instant_reload)

[DISABLE]
bl4_instant_reload_hook_site:
  readmem(bl4_instant_reload_hook_saved,6)
unregistersymbol(bl4_instant_reload)
unregistersymbol(bl4_instant_reload_hook_saved)
unregistersymbol(bl4_instant_reload_hook_site)
dealloc(bl4_instant_reload_hook_mem)
