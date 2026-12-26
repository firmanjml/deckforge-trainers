// Use the source's 100000 timer delta, then replay both displaced instructions.
// Completed brewing progress is not undone when the code hook is disabled.

[ENABLE]
aobscanmodule(hl_brew_scan,HogwartsLegacy.exe,F2 0F 59 ?? F2 48 0F 2C ?? 48 8B 4F 58 48 03 CB)
aobscanregion(hl_brew_site,hl_brew_scan+9,hl_brew_scan+0xF,48 8B 4F 58 48 03 CB)
assert(hl_brew_site,48 8B 4F 58 48 03 CB)
alloc(hl_brew_mem,1024,hl_brew_site)
label(hl_brew_return)

hl_brew_mem:
  mov rbx,#100000
  mov rcx,[rdi+0x58]
  add rcx,rbx
  jmp hl_brew_return

hl_brew_site:
  jmp hl_brew_mem
  nop 2
hl_brew_return:

registersymbol(hl_brew_site)

[DISABLE]
hl_brew_site:
  db 48 8B 4F 58 48 03 CB
unregistersymbol(hl_brew_site)
dealloc(hl_brew_mem)
