[ENABLE]
aobscanmodule(cp_daytime_scan,Cyberpunk2077.exe,F3 48 0F 2C F8 48 8B 01 8B D7 FF ?? ?? ?? 00 00 ?? 8B ?? E8)
aobscanregion(cp_daytime_site,cp_daytime_scan+0x5,cp_daytime_scan+0x9,48 8B 01 8B D7)
assert(cp_daytime_site,48 8B 01 8B D7)
alloc(cp_daytime_mem,0x1000,cp_daytime_site)
label(cp_daytime_return)
label(cp_daytime_code)
label(cp_freeze_daytime)
label(cp_daytime_add)

cp_daytime_mem:
  mov rax,[rcx]
  mov edx,edi
  cmp dword ptr [cp_daytime_add],0x1
  jne @f
  mov dword ptr [cp_daytime_add],0x0
  mov edx,#3600
  jmp cp_daytime_code
@@:
  cmp dword ptr [cp_freeze_daytime],0x1
  jne cp_daytime_code
  xor edx,edx

cp_daytime_code:
  jmp cp_daytime_return

align 0x10
cp_freeze_daytime:
  dd 0

cp_daytime_add:
  dd 0

cp_daytime_site:
  jmp cp_daytime_mem
cp_daytime_return:
registersymbol(cp_daytime_site)
registersymbol(cp_freeze_daytime)
registersymbol(cp_daytime_add)

[DISABLE]
cp_daytime_site:
  db 48 8B 01 8B D7
unregistersymbol(cp_daytime_add)
unregistersymbol(cp_freeze_daytime)
unregistersymbol(cp_daytime_site)
dealloc(cp_daytime_mem)
