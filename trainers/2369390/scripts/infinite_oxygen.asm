[ENABLE]
aobscanmodule(fc6_infinite_oxygen_site,FC_m64d3d12.dll,48 8B 01 FF 50 38 48 8B ?? ?? ?? 00 00 E8 ?? ?? ?? ?? 0F 28 ?? 0F 2F ?? ?? ?? ?? ?? 0F 86 ?? ?? 00 00)
assert(fc6_infinite_oxygen_site,48 8B 01 FF 50 38)
alloc(fc6_infinite_oxygen_mem,0x1000,fc6_infinite_oxygen_site)
label(fc6_infinite_oxygen_return)

fc6_infinite_oxygen_mem:
  movss xmm1,dword ptr [rcx+0x1c]
  mov rax,qword ptr [rcx]
  call qword ptr [rax+0x38]
  jmp fc6_infinite_oxygen_return

fc6_infinite_oxygen_site:
  jmp fc6_infinite_oxygen_mem
  nop 0x1
fc6_infinite_oxygen_return:

registersymbol(fc6_infinite_oxygen_site)

[DISABLE]
fc6_infinite_oxygen_site:
  db 48 8B 01 FF 50 38

unregistersymbol(fc6_infinite_oxygen_site)
dealloc(fc6_infinite_oxygen_mem)
