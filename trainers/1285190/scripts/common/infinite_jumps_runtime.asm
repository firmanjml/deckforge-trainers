[ENABLE]
aobscanmodule(bl4_infinite_jumps_hook_site,Borderlands4.exe,8B 86 ?? ?? 00 00 89 86 ?? ?? 00 00 ?? 85 ?? 0F 84 ?? ?? 00 00 0F B6 ?? ?? ?? 00 00)
assert(bl4_infinite_jumps_hook_site,8B 86 ?? ?? 00 00)
alloc(bl4_infinite_jumps_hook_mem,0x1000,bl4_infinite_jumps_hook_site)
label(bl4_infinite_jumps_hook_return)
label(bl4_infinite_jumps_hook_saved)
label(bl4_infinite_jumps_hook_code)
label(bl4_infjumps)

bl4_infinite_jumps_hook_mem:
  cmp dword ptr [bl4_infjumps],0x1
  jne bl4_infinite_jumps_hook_code
  mov rax,[bl4_player]
  cmp rax,rsi
  jne bl4_infinite_jumps_hook_code
  db C7 86 // mov [rsi+s1],0
  readmem(bl4_infinite_jumps_hook_site+0x2,4)
  db 00 00 00 00

bl4_infinite_jumps_hook_code:
  db 8B 86 // mov eax,[rsi+s1]
  readmem(bl4_infinite_jumps_hook_site+0x2,4)
  jmp bl4_infinite_jumps_hook_return

align 0x10
bl4_infjumps:
  dd 0

bl4_infinite_jumps_hook_saved:
  readmem(bl4_infinite_jumps_hook_site,6)

bl4_infinite_jumps_hook_site:
  jmp bl4_infinite_jumps_hook_mem
  nop 0x1
bl4_infinite_jumps_hook_return:
registersymbol(bl4_infinite_jumps_hook_site)
registersymbol(bl4_infinite_jumps_hook_saved)
registersymbol(bl4_infjumps)

[DISABLE]
bl4_infinite_jumps_hook_site:
  readmem(bl4_infinite_jumps_hook_saved,6)
unregistersymbol(bl4_infjumps)
unregistersymbol(bl4_infinite_jumps_hook_saved)
unregistersymbol(bl4_infinite_jumps_hook_site)
dealloc(bl4_infinite_jumps_hook_mem)
