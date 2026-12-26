[ENABLE]
aobscanmodule(hl_brew_site,HogwartsLegacy.exe,48 8B 53 58 48 03 D0 48 89 ?? ?? ?? 8B)
assert(hl_brew_site,48 8B 53 58 48 03 D0)
alloc(hl_brew_mem,1024,hl_brew_site)
label(hl_brew_return)

hl_brew_mem:
  mov rax,#100000
  mov rdx,[rbx+0x58]
  add rdx,rax
  jmp hl_brew_return

hl_brew_site:
  jmp hl_brew_mem
  nop 2
hl_brew_return:

registersymbol(hl_brew_site)

[DISABLE]
hl_brew_site:
  db 48 8B 53 58 48 03 D0
unregistersymbol(hl_brew_site)
dealloc(hl_brew_mem)
