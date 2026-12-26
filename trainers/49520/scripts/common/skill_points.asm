[ENABLE]
aobscanmodule(bl2_skill_points_site,Borderlands2.exe,83 B8 74 02 00 00 00 0F 8E ?? ?? ?? ?? 8B 97 60 02 00 00)
assert(bl2_skill_points_site,83 B8 74 02 00 00 00)
alloc(bl2_skill_points_mem,0x1000,bl2_skill_points_site)
label(bl2_infinite_skill_points_skip)
label(bl2_reset_skill_points_skip)
label(bl2_skill_points_return)
label(bl2_infinite_skill_points)
label(bl2_reset_skill_points)

bl2_skill_points_mem:
  cmp dword ptr [bl2_infinite_skill_points],1
  jne bl2_infinite_skill_points_skip
  mov dword ptr [eax+0x274],0x64

bl2_infinite_skill_points_skip:
  cmp dword ptr [bl2_reset_skill_points],1
  jne bl2_reset_skill_points_skip
  mov dword ptr [bl2_reset_skill_points],0
  mov dword ptr [eax+0x274],0

bl2_reset_skill_points_skip:
  cmp dword ptr [eax+0x274],0
  jmp bl2_skill_points_return

align 0x10
bl2_infinite_skill_points:
  dd 0

bl2_reset_skill_points:
  dd 0

bl2_skill_points_site:
  jmp bl2_skill_points_mem
  nop 0x2
bl2_skill_points_return:

registersymbol(bl2_skill_points_site)
registersymbol(bl2_infinite_skill_points)
registersymbol(bl2_reset_skill_points)

[DISABLE]
bl2_skill_points_site:
  db 83 B8 74 02 00 00 00

unregistersymbol(bl2_reset_skill_points)
unregistersymbol(bl2_infinite_skill_points)
unregistersymbol(bl2_skill_points_site)
dealloc(bl2_skill_points_mem)
