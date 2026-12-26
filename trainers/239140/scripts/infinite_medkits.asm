[ENABLE]
aobscanmodule(dl1_infinite_medkits_site,gamedll_x64_rwdi.dll,41 8B 46 40 41 39 47 40 7E ?? ?? 8B ?? 8B ?? 24 38)
assert(dl1_infinite_medkits_site,41 8B 46 40 41 39 47 40)
alloc(dl1_infinite_medkits_mem,0x1000,dl1_infinite_medkits_site)
label(dl1_infinite_medkits_return)

dl1_infinite_medkits_mem:
  mov eax,#100
  mov [r14+0x40],eax
  cmp [r15+0x40],eax
  jmp dl1_infinite_medkits_return

dl1_infinite_medkits_site:
  jmp dl1_infinite_medkits_mem
  nop 0x3
dl1_infinite_medkits_return:

registersymbol(dl1_infinite_medkits_site)

[DISABLE]
dl1_infinite_medkits_site:
  db 41 8B 46 40 41 39 47 40

unregistersymbol(dl1_infinite_medkits_site)
dealloc(dl1_infinite_medkits_mem)
