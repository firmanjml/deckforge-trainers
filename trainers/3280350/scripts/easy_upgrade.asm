[ENABLE]
aobscanmodule(ds2_easy_upgrade_site,DS2.exe,44 39 74 84 ?? 7F ?? ?? ?? ?? ?? ?? ?? 83 ?? 06 7C)
assert(ds2_easy_upgrade_site,44 39 74 84 ??)
alloc(ds2_easy_upgrade_mem,0x1000,ds2_easy_upgrade_site)
label(ds2_easy_upgrade_return)
label(ds2_easy_upgrade_saved)

ds2_easy_upgrade_mem:
  push rax
  db 48 8D 44 24 // lea rax,[rsp+stock offset]
  readmem(ds2_easy_upgrade_site+0x4,1)
  add rax,8
  mov dword ptr [rax],0x98967F
  mov dword ptr [rax+0x4],0x98967F
  mov dword ptr [rax+0x8],0x98967F
  mov dword ptr [rax+0xC],0x98967F
  mov dword ptr [rax+0x10],0x98967F
  mov dword ptr [rax+0x14],0x98967F
  pop rax
  readmem(ds2_easy_upgrade_site,5)
  jmp ds2_easy_upgrade_return

ds2_easy_upgrade_saved:
  readmem(ds2_easy_upgrade_site,5)

ds2_easy_upgrade_site:
  jmp ds2_easy_upgrade_mem
ds2_easy_upgrade_return:

registersymbol(ds2_easy_upgrade_site)
registersymbol(ds2_easy_upgrade_saved)

[DISABLE]
ds2_easy_upgrade_site:
  readmem(ds2_easy_upgrade_saved,5)

unregistersymbol(ds2_easy_upgrade_saved)
unregistersymbol(ds2_easy_upgrade_site)
dealloc(ds2_easy_upgrade_mem)
