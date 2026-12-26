[ENABLE]
aobscanmodule(sr_no_reload_site,SaintsRow_DX12.exe,0F 10 41 08 0F 11 45 ?? ?? 8B ?? ?? EB ?? ?? 8B)
assert(sr_no_reload_site,0F 10 41 08 0F 11 45 ??)
alloc(sr_no_reload_mem,0x1000,sr_no_reload_site)
label(sr_no_reload_at_11)
label(sr_no_reload_return)
label(sr_no_reload_saved)

sr_no_reload_mem:
  cmp dword ptr [rcx+8],1
  jle sr_no_reload_at_11
  mov dword ptr [rcx+8],0x63

sr_no_reload_at_11:
  movups xmm0,[rcx+8]
  db 0F 11 45 // movups xmmword ptr [rbp], xmm0 <s1>
  readmem(sr_no_reload_site+0x7,1)
  jmp sr_no_reload_return

sr_no_reload_saved:
  readmem(sr_no_reload_site,8)

sr_no_reload_site:
  jmp sr_no_reload_mem
  nop 0x3
sr_no_reload_return:

registersymbol(sr_no_reload_site)
registersymbol(sr_no_reload_saved)

[DISABLE]
sr_no_reload_site:
  readmem(sr_no_reload_saved,8)

unregistersymbol(sr_no_reload_saved)
unregistersymbol(sr_no_reload_site)
dealloc(sr_no_reload_mem)
