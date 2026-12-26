// Zero the required amount, then replay the load and comparison for the following branch.

[ENABLE]
aobscanmodule(hl_brew_req_site,HogwartsLegacy.exe,8B 48 0C 39 48 08 7F ?? 48 83 ?? 10 ?? ?? ?? 75 ?? ?? 01)
assert(hl_brew_req_site,8B 48 0C 39 48 08)
alloc(hl_brew_req_mem,1024,hl_brew_req_site)
label(hl_brew_req_return)

hl_brew_req_mem:
  mov dword ptr [rax+0x08],0
  mov ecx,[rax+0x0C]
  cmp [rax+0x08],ecx
  jmp hl_brew_req_return

hl_brew_req_site:
  jmp hl_brew_req_mem
  nop
hl_brew_req_return:

registersymbol(hl_brew_req_site)

[DISABLE]
hl_brew_req_site:
  db 8B 48 0C 39 48 08
unregistersymbol(hl_brew_req_site)
dealloc(hl_brew_req_mem)
