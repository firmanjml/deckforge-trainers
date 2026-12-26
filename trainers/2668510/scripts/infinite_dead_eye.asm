[ENABLE]
aobscanmodule(rdr_infinite_dead_eye_scan,RDR.exe,4D 85 C9 0F 84 ?? ?? 00 00 F3 41 0F 10 81 ?? ?? 00 00 F3 ?? 0F 5E ?? ?? ?? 00 00)
aobscanregion(rdr_infinite_dead_eye_site,rdr_infinite_dead_eye_scan+0x9,rdr_infinite_dead_eye_scan+0x11,F3 41 0F 10 81 ?? ?? 00 00)
assert(rdr_infinite_dead_eye_site,F3 41 0F 10 81 ?? ?? 00 00)
alloc(rdr_infinite_dead_eye_mem,0x1000,rdr_infinite_dead_eye_site)
label(rdr_infinite_dead_eye_return)
label(rdr_infinite_dead_eye_saved)

rdr_infinite_dead_eye_mem:
  push rdx
  db 49 8D 91 // lea rdx,[r9+meter offset]
  readmem(rdr_infinite_dead_eye_site+0x5,4)
  movss xmm0,dword ptr [rdx+4]
  movss dword ptr [rdx],xmm0
  pop rdx
  jmp rdr_infinite_dead_eye_return

rdr_infinite_dead_eye_saved:
  readmem(rdr_infinite_dead_eye_site,9)

rdr_infinite_dead_eye_site:
  jmp rdr_infinite_dead_eye_mem
  nop 0x4
rdr_infinite_dead_eye_return:

registersymbol(rdr_infinite_dead_eye_site)
registersymbol(rdr_infinite_dead_eye_saved)

[DISABLE]
rdr_infinite_dead_eye_site:
  readmem(rdr_infinite_dead_eye_saved,9)

unregistersymbol(rdr_infinite_dead_eye_saved)
unregistersymbol(rdr_infinite_dead_eye_site)
dealloc(rdr_infinite_dead_eye_mem)
