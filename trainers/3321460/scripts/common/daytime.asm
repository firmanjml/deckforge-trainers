[ENABLE]
aobscanmodule(cd_daytime_site,CrimsonDesert.exe,C4 E1 FA 2C D9 48 03 D8 E8 ?? ?? ?? ?? 48 89 05 ?? ?? ?? ?? 80 3D)
assert(cd_daytime_site,C4 E1 FA 2C D9 48 03 D8)
alloc(cd_daytime_mem,0x1000,cd_daytime_site)
label(cd_daytime_code)
label(cd_daytime_return)
label(cd_daytime_saved)
label(cd_daytime_add)

cd_daytime_mem:
  readmem(cd_daytime_site,8)
  cmp rbx,0x989680 // 10000000
  ja cd_daytime_code
  cmp rbx,0x64
  jb cd_daytime_code
  cmp dword ptr [cd_daytime_add],1
  jne cd_daytime_code
  mov dword ptr [cd_daytime_add],0
  mov rbx,0x11E1A300 // 300000000

cd_daytime_code:
  jmp cd_daytime_return

cd_daytime_saved:
  readmem(cd_daytime_site,8)

align 0x10
cd_daytime_add:
  dd 0

cd_daytime_site:
  jmp cd_daytime_mem
  nop 0x3
cd_daytime_return:

registersymbol(cd_daytime_site)
registersymbol(cd_daytime_saved)
registersymbol(cd_daytime_add)

[DISABLE]
cd_daytime_site:
  readmem(cd_daytime_saved,8)

unregistersymbol(cd_daytime_add)
unregistersymbol(cd_daytime_saved)
unregistersymbol(cd_daytime_site)
dealloc(cd_daytime_mem)
