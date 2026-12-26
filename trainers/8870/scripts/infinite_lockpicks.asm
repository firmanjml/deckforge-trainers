[ENABLE]
aobscanmodule(bsi_infinite_lockpicks_site,BioShockInfinite.exe,8B 41 64 C2 04 00 8B 41 68 C2 04 00 8B 41 5C)
assert(bsi_infinite_lockpicks_site,8B 41 64 C2 04 00)
alloc(bsi_infinite_lockpicks_mem,0x1000,bsi_infinite_lockpicks_site)
label(bsi_infinite_lockpicks_return)

bsi_infinite_lockpicks_mem:
  mov eax,0x3e7
  mov dword ptr [ecx+0x64],eax
  ret 4
  jmp bsi_infinite_lockpicks_return

bsi_infinite_lockpicks_site:
  jmp bsi_infinite_lockpicks_mem
  nop 0x1
bsi_infinite_lockpicks_return:

registersymbol(bsi_infinite_lockpicks_site)

[DISABLE]
bsi_infinite_lockpicks_site:
  db 8B 41 64 C2 04 00

unregistersymbol(bsi_infinite_lockpicks_site)
dealloc(bsi_infinite_lockpicks_mem)
