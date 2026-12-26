[ENABLE]
aobscanmodule(dl1_infinite_throwables_site,gamedll_x64_rwdi.dll,41 8B 45 40 89 43 0C 66 ?? 0F 6E)
assert(dl1_infinite_throwables_site,41 8B 45 40 89 43 0C)
alloc(dl1_infinite_throwables_mem,0x1000,dl1_infinite_throwables_site)
label(dl1_infinite_throwables_return)

dl1_infinite_throwables_mem:
  mov eax,#99
  mov [r13+0x40],eax
  mov [rbx+0xC],eax
  jmp dl1_infinite_throwables_return

dl1_infinite_throwables_site:
  jmp dl1_infinite_throwables_mem
  nop 0x2
dl1_infinite_throwables_return:

registersymbol(dl1_infinite_throwables_site)

[DISABLE]
dl1_infinite_throwables_site:
  db 41 8B 45 40 89 43 0C

unregistersymbol(dl1_infinite_throwables_site)
dealloc(dl1_infinite_throwables_mem)
