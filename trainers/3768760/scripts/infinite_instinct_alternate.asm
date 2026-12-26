[ENABLE]
aobscanmodule(fl_infinite_instinct_alternate_site,007FirstLight.exe,41 0F 2F 44 04 04 76 ?? 32 ?? EB)
assert(fl_infinite_instinct_alternate_site,41 0F 2F 44 04 04)
alloc(fl_infinite_instinct_alternate_mem,0x1000,fl_infinite_instinct_alternate_site)
label(fl_infinite_instinct_alternate_return)
label(fl_infinite_instinct_alternate_saved)

fl_infinite_instinct_alternate_mem:
  push rdx
  mov edx,[r12+rax]
  mov [r12+rax+4],edx
  pop rdx
  readmem(fl_infinite_instinct_alternate_site,6)
  jmp fl_infinite_instinct_alternate_return

fl_infinite_instinct_alternate_saved:
  readmem(fl_infinite_instinct_alternate_site,6)

fl_infinite_instinct_alternate_site:
  jmp fl_infinite_instinct_alternate_mem
  nop 0x1
fl_infinite_instinct_alternate_return:

registersymbol(fl_infinite_instinct_alternate_site)
registersymbol(fl_infinite_instinct_alternate_saved)

[DISABLE]
fl_infinite_instinct_alternate_site:
  readmem(fl_infinite_instinct_alternate_saved,6)

unregistersymbol(fl_infinite_instinct_alternate_saved)
unregistersymbol(fl_infinite_instinct_alternate_site)
dealloc(fl_infinite_instinct_alternate_mem)
