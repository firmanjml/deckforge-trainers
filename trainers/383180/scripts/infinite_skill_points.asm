[ENABLE]
aobscanmodule(dir_infinite_skill_points_site,gamedll_x64_rwdi.dll,48 8B 42 08 F3 44 0F 2C 48 08 E8)
assert(dir_infinite_skill_points_site,48 8B 42 08 F3 44 0F 2C 48 08)
alloc(dir_infinite_skill_points_mem,0x1000,dir_infinite_skill_points_site)
label(dir_infinite_skill_points_return)

dir_infinite_skill_points_mem:
  mov rax,qword ptr [rdx+8]
  mov dword ptr [rax+8],0x4479c000
  mov dword ptr [rax+0xc],0x4479c000
  cvttss2si r9d,dword ptr [rax+8]
  jmp dir_infinite_skill_points_return

dir_infinite_skill_points_site:
  jmp dir_infinite_skill_points_mem
  nop 0x5
dir_infinite_skill_points_return:

registersymbol(dir_infinite_skill_points_site)

[DISABLE]
dir_infinite_skill_points_site:
  db 48 8B 42 08 F3 44 0F 2C 48 08

unregistersymbol(dir_infinite_skill_points_site)
dealloc(dir_infinite_skill_points_mem)
