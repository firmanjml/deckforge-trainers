[ENABLE]
aobscanmodule(sr_gun_site,SaintsRow_DX12.exe,0F B7 97 ?? ?? 00 00 85 D2 74 ?? 48 8B ?? ?? ?? 00 00 ?? 39 ?? 75)
assert(sr_gun_site,0F B7 97 ?? ?? 00 00)
alloc(sr_gun_mem,0x1000,sr_gun_site)
label(sr_gun_return)
label(sr_gun_saved)
label(sr_gun)

sr_gun_mem:
  mov qword ptr [sr_gun],rdi
  db 0F B7 97 // movzx edx, word ptr [rdi] <s1>
  readmem(sr_gun_site+0x3,2)
  db 00 00
  jmp sr_gun_return

sr_gun_saved:
  readmem(sr_gun_site,7)

align 0x10
sr_gun:
  dq 0

sr_gun_site:
  jmp sr_gun_mem
  nop 0x2
sr_gun_return:

registersymbol(sr_gun_site)
registersymbol(sr_gun_saved)
registersymbol(sr_gun)

[DISABLE]
sr_gun_site:
  readmem(sr_gun_saved,7)

unregistersymbol(sr_gun)
unregistersymbol(sr_gun_saved)
unregistersymbol(sr_gun_site)
dealloc(sr_gun_mem)
