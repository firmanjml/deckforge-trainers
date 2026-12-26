[ENABLE]
aobscanmodule(fo4_daytime_hook_site,Fallout4.exe,F3 0F 58 70 30 41 0F 2F F2 0F 86)
assert(fo4_daytime_hook_site,F3 0F 58 70 30)
alloc(fo4_daytime_hook_mem,0x1000,fo4_daytime_hook_site)
label(fo4_daytime_hook_return)
label(fo4_daytime_hook_code)
label(fo4_freeze_daytime)
label(fo4_daytime_inc)
label(fo4_daytime_dec)
label(fo4_daytime_hook_saved_daytime)
label(fo4_daytime_hook_float_1)
label(fo4_daytime_hook_float_0)

fo4_daytime_hook_mem:
  addss xmm6,[rax+0x30]
  cmp dword ptr [fo4_freeze_daytime],0x1
  jne @f
  movss xmm6,[rax+0x30]
@@:
  cmp dword ptr [fo4_daytime_inc],0x1
  jne @f
  mov dword ptr [fo4_daytime_inc],0x0
  addss xmm6,[fo4_daytime_hook_float_1]
@@:
  cmp dword ptr [fo4_daytime_dec],0x1
  jne @f
  mov dword ptr [fo4_daytime_dec],0x0
  subss xmm6,[fo4_daytime_hook_float_1]
@@:
  comiss xmm6,[fo4_daytime_hook_float_0]
  jae fo4_daytime_hook_code
  addss xmm6,xmm10

fo4_daytime_hook_code:
  jmp fo4_daytime_hook_return

align 0x10
fo4_freeze_daytime:
  dd 0

fo4_daytime_inc:
  dd 0

fo4_daytime_dec:
  dd 0

align 0x10
fo4_daytime_hook_saved_daytime:
  dd 0

align 0x10
fo4_daytime_hook_float_1:
  dd (float)1

fo4_daytime_hook_float_0:
  dd (float)0

fo4_daytime_hook_site:
  jmp fo4_daytime_hook_mem
fo4_daytime_hook_return:
registersymbol(fo4_daytime_hook_site)
registersymbol(fo4_freeze_daytime)
registersymbol(fo4_daytime_inc)
registersymbol(fo4_daytime_dec)

[DISABLE]
fo4_daytime_hook_site:
  db F3 0F 58 70 30
unregistersymbol(fo4_daytime_dec)
unregistersymbol(fo4_daytime_inc)
unregistersymbol(fo4_freeze_daytime)
unregistersymbol(fo4_daytime_hook_site)
dealloc(fo4_daytime_hook_mem)
