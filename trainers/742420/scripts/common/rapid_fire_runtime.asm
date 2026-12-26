[ENABLE]
aobscanmodule(sr_rapid_fire_runtime_site,SaintsRow_DX12.exe,8B 8C 3B ?? ?? 00 00 85 ?? 0F 88 ?? ?? 00 00 8B ?? ?? ?? ?? ?? 3B ?? 7E)
assert(sr_rapid_fire_runtime_site,8B 8C 3B ?? ?? 00 00)
alloc(sr_rapid_fire_runtime_mem,0x1000,sr_rapid_fire_runtime_site)
label(sr_rapid_fire_runtime_at_2b)
label(sr_rapid_fire_runtime_return)
label(sr_rapid_fire_runtime_saved)
label(sr_rapid_fire)

sr_rapid_fire_runtime_mem:
  cmp dword ptr [sr_rapid_fire],1
  jne sr_rapid_fire_runtime_at_2b
  mov rcx,sr_gun
  cmp qword ptr [rcx],rdi
  jne sr_rapid_fire_runtime_at_2b
  db C7 84 3B // mov dword ptr [rbx + rdi], 0 <s1>
  readmem(sr_rapid_fire_runtime_site+0x3,2)
  db 00 00 00 00 00 00

sr_rapid_fire_runtime_at_2b:
  db 8B 8C 3B // mov ecx, dword ptr [rbx + rdi] <s1>
  readmem(sr_rapid_fire_runtime_site+0x3,2)
  db 00 00
  jmp sr_rapid_fire_runtime_return

sr_rapid_fire_runtime_saved:
  readmem(sr_rapid_fire_runtime_site,7)

align 0x10
sr_rapid_fire:
  dd 0

sr_rapid_fire_runtime_site:
  jmp sr_rapid_fire_runtime_mem
  nop 0x2
sr_rapid_fire_runtime_return:

registersymbol(sr_rapid_fire_runtime_site)
registersymbol(sr_rapid_fire_runtime_saved)
registersymbol(sr_rapid_fire)

[DISABLE]
sr_rapid_fire_runtime_site:
  readmem(sr_rapid_fire_runtime_saved,7)

unregistersymbol(sr_rapid_fire)
unregistersymbol(sr_rapid_fire_runtime_saved)
unregistersymbol(sr_rapid_fire_runtime_site)
dealloc(sr_rapid_fire_runtime_mem)
