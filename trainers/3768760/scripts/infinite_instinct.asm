[ENABLE]
aobscanmodule(fl_infinite_instinct_site,007FirstLight.exe,C4 C1 78 2F 44 04 04 76 ?? 32 ?? EB)
assert(fl_infinite_instinct_site,C4 C1 78 2F 44 04 04)
alloc(fl_infinite_instinct_mem,0x1000,fl_infinite_instinct_site)
label(fl_infinite_instinct_return)
label(fl_infinite_instinct_saved)

fl_infinite_instinct_mem:
  push rdx
  mov edx,[r12+rax]
  mov [r12+rax+4],edx
  pop rdx
  readmem(fl_infinite_instinct_site,7)
  jmp fl_infinite_instinct_return

fl_infinite_instinct_saved:
  readmem(fl_infinite_instinct_site,7)

fl_infinite_instinct_site:
  jmp fl_infinite_instinct_mem
  nop 0x2
fl_infinite_instinct_return:

registersymbol(fl_infinite_instinct_site)
registersymbol(fl_infinite_instinct_saved)

[DISABLE]
fl_infinite_instinct_site:
  readmem(fl_infinite_instinct_saved,7)

unregistersymbol(fl_infinite_instinct_saved)
unregistersymbol(fl_infinite_instinct_site)
dealloc(fl_infinite_instinct_mem)
