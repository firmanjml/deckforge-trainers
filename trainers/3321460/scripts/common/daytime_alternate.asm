[ENABLE]
aobscanmodule(cd_daytime_alternate_site,CrimsonDesert.exe,F3 48 0F 2C C0 48 03 C1 48 01 05 ?? ?? ?? ?? EB ?? E8)
assert(cd_daytime_alternate_site,F3 48 0F 2C C0 48 03 C1)
alloc(cd_daytime_alternate_mem,0x1000,cd_daytime_alternate_site)
label(cd_daytime_alternate_code)
label(cd_daytime_alternate_return)
label(cd_daytime_alternate_saved)
label(cd_daytime_alternate_add)

cd_daytime_alternate_mem:
  readmem(cd_daytime_alternate_site,8)
  cmp rax,0x989680 // 10000000
  ja cd_daytime_alternate_code
  cmp rax,0x64
  jb cd_daytime_alternate_code
  cmp dword ptr [cd_daytime_alternate_add],1
  jne cd_daytime_alternate_code
  mov dword ptr [cd_daytime_alternate_add],0
  mov rax,0x11E1A300 // 300000000

cd_daytime_alternate_code:
  jmp cd_daytime_alternate_return

cd_daytime_alternate_saved:
  readmem(cd_daytime_alternate_site,8)

align 0x10
cd_daytime_alternate_add:
  dd 0

cd_daytime_alternate_site:
  jmp cd_daytime_alternate_mem
  nop 0x3
cd_daytime_alternate_return:

registersymbol(cd_daytime_alternate_site)
registersymbol(cd_daytime_alternate_saved)
registersymbol(cd_daytime_alternate_add)

[DISABLE]
cd_daytime_alternate_site:
  readmem(cd_daytime_alternate_saved,8)

unregistersymbol(cd_daytime_alternate_add)
unregistersymbol(cd_daytime_alternate_saved)
unregistersymbol(cd_daytime_alternate_site)
dealloc(cd_daytime_alternate_mem)
