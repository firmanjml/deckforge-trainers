[ENABLE]
aobscanmodule(hl_conjure_site,HogwartsLegacy.exe,80 B9 AB 03 00 00 00 74 ?? 80 ?? ?? ?? 00 00 00 75 ?? 80 ?? ?? ?? 00 00 00 74 ?? E8 ?? ?? ?? ?? 84 C0)
assert(hl_conjure_site,80 B9 AB 03 00 00 00)
alloc(hl_conjure_mem,1024,hl_conjure_site)
label(hl_conjure_return)

hl_conjure_mem:
  mov byte ptr [rcx+0x3AB],1
  cmp byte ptr [rcx+0x3AB],0
  jmp hl_conjure_return

hl_conjure_site:
  jmp hl_conjure_mem
  nop 2
hl_conjure_return:
registersymbol(hl_conjure_site)

[DISABLE]
hl_conjure_site:
  db 80 B9 AB 03 00 00 00
unregistersymbol(hl_conjure_site)
dealloc(hl_conjure_mem)
