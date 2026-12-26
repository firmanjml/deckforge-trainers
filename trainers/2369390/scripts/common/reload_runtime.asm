[ENABLE]
aobscanmodule(fc6_reload_runtime_site,FC_m64d3d12.dll,83 B9 ?? ?? 00 00 00 75 ?? 48 8B ?? ?? ?? 00 00 ?? C9 48 85)
assert(fc6_reload_runtime_site,83 B9 ?? ?? 00 00 00)
alloc(fc6_reload_runtime_mem,0x1000,fc6_reload_runtime_site)
label(fc6_reload_runtime_at_27)
label(fc6_reload_runtime_at_48)
label(fc6_reload_runtime_return)
label(fc6_reload_runtime_saved)
label(fc6_no_reload)
label(fc6_magazine_count)
label(fc6_magazine)

fc6_reload_runtime_mem:
  cmp qword ptr [fc6_magazine],rcx
  je fc6_reload_runtime_at_27
  inc dword ptr [fc6_magazine_count]
  cmp dword ptr [fc6_magazine_count],0x32
  jl fc6_reload_runtime_at_48
  mov qword ptr [fc6_magazine],rcx

fc6_reload_runtime_at_27:
  mov dword ptr [fc6_magazine_count],0
  cmp dword ptr [fc6_no_reload],1
  jne fc6_reload_runtime_at_48
  db C7 81 // mov dword ptr [rcx], 0x63 <s1>
  readmem(fc6_reload_runtime_site+0x2,2)
  db 00 00 63 00 00 00

fc6_reload_runtime_at_48:
  db 83 B9 // cmp dword ptr [rcx], 0 <s1>
  readmem(fc6_reload_runtime_site+0x2,2)
  db 00 00 00
  jmp fc6_reload_runtime_return

fc6_reload_runtime_saved:
  readmem(fc6_reload_runtime_site,7)

align 0x10
fc6_no_reload:
  dd 0

fc6_magazine_count:
  dq 0

fc6_magazine:
  dq 0

fc6_reload_runtime_site:
  jmp fc6_reload_runtime_mem
  nop 0x2
fc6_reload_runtime_return:

registersymbol(fc6_reload_runtime_site)
registersymbol(fc6_reload_runtime_saved)
registersymbol(fc6_no_reload)
registersymbol(fc6_magazine_count)
registersymbol(fc6_magazine)

[DISABLE]
fc6_reload_runtime_site:
  readmem(fc6_reload_runtime_saved,7)

unregistersymbol(fc6_magazine)
unregistersymbol(fc6_magazine_count)
unregistersymbol(fc6_no_reload)
unregistersymbol(fc6_reload_runtime_saved)
unregistersymbol(fc6_reload_runtime_site)
dealloc(fc6_reload_runtime_mem)
