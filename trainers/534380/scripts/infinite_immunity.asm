[ENABLE]
aobscanmodule(dl2_infinite_immunity_site,gamedll_ph_x64_rwdi.dll,F3 0F 10 47 2C F3 0F 10 ?? 20 F3 ?? 0F 59 ?? F3 0F 5C ?? 0F 57 ?? E8 ?? ?? ?? ?? F3 0F 11 ?? 2C ?? 0F 2F)
assert(dl2_infinite_immunity_site,F3 0F 10 47 2C)
alloc(dl2_infinite_immunity_mem,4096,dl2_infinite_immunity_site)
label(dl2_infinite_immunity_saved)
label(dl2_infinite_immunity_return)

dl2_infinite_immunity_mem:
mov dword ptr [rdi+0x2C],0x461c3c00
  readmem(dl2_infinite_immunity_site,5)
  jmp dl2_infinite_immunity_return

align 8

dl2_infinite_immunity_saved:
  readmem(dl2_infinite_immunity_site,5)

dl2_infinite_immunity_site:
  jmp dl2_infinite_immunity_mem
dl2_infinite_immunity_return:

registersymbol(dl2_infinite_immunity_site)
registersymbol(dl2_infinite_immunity_saved)

[DISABLE]
dl2_infinite_immunity_site:
  readmem(dl2_infinite_immunity_saved,5)
unregistersymbol(dl2_infinite_immunity_saved)
unregistersymbol(dl2_infinite_immunity_site)
dealloc(dl2_infinite_immunity_mem)
