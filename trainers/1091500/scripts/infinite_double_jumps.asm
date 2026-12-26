[ENABLE]
aobscanmodule(cp_infinite_double_jumps_site,Cyberpunk2077.exe,48 8B 48 08 49 3B C8 74 ?? 48 83 ?? ?? EB ?? ?? 89 ?? ?? 8B ?? 10 89 ?? ?? ?? 8D ?? ?? ?? 39)
assert(cp_infinite_double_jumps_site,48 8B 48 08 49 3B C8)
alloc(cp_infinite_double_jumps_mem,0x1000,cp_infinite_double_jumps_site)
label(cp_infinite_double_jumps_return)
label(cp_infinite_double_jumps_code)
label(cp_infinite_double_jumps_data_300)

cp_infinite_double_jumps_mem:
  mov rcx,[rax+0x8]
  cmp rcx,[cp_infinite_double_jumps_data_300]
  jne cp_infinite_double_jumps_code
  mov dword ptr [rax+0x10],0x0

cp_infinite_double_jumps_code:
  cmp rcx,r8
  jmp cp_infinite_double_jumps_return

align 0x10
cp_infinite_double_jumps_data_300:
  dq 0xED9449382C6F13F3

cp_infinite_double_jumps_site:
  jmp cp_infinite_double_jumps_mem
  nop 0x2
cp_infinite_double_jumps_return:
registersymbol(cp_infinite_double_jumps_site)

[DISABLE]
cp_infinite_double_jumps_site:
  db 48 8B 48 08 49 3B C8
unregistersymbol(cp_infinite_double_jumps_site)
dealloc(cp_infinite_double_jumps_mem)
