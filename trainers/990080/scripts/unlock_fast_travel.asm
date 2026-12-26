// Disabling restores code; discovered location flags remain set, as in the source.

[ENABLE]
aobscanmodule(hl_fast_travel_site,HogwartsLegacy.exe,80 B9 ?? ?? 00 00 00 74 ?? ?? C0 48 83 C4 ?? C3 80 ?? ?? ?? 00 00 01 75)
assert(hl_fast_travel_site,80 B9 ?? ?? 00 00 00)
alloc(hl_fast_travel_mem,1024,hl_fast_travel_site)
label(hl_fast_travel_original)
label(hl_fast_travel_return)

hl_fast_travel_mem:
  push rdx
  mov edx,[hl_fast_travel_original+2]
  mov byte ptr [rcx+rdx],1
  pop rdx
hl_fast_travel_original:
  readmem(hl_fast_travel_site,7)
  jmp hl_fast_travel_return

hl_fast_travel_site:
  jmp hl_fast_travel_mem
  nop 2
hl_fast_travel_return:
registersymbol(hl_fast_travel_site)
registersymbol(hl_fast_travel_original)

[DISABLE]
hl_fast_travel_site:
  readmem(hl_fast_travel_original,7)
unregistersymbol(hl_fast_travel_original)
unregistersymbol(hl_fast_travel_site)
dealloc(hl_fast_travel_mem)
