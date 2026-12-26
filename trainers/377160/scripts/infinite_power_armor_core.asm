[ENABLE]
aobscanmodule(fo4_infinite_power_armor_core_site,Fallout4.exe,44 0F 28 C0 FF 50 38 ?? ?? ?? ?? F3 44 0F 5C)
assert(fo4_infinite_power_armor_core_site,44 0F 28 C0 FF 50 38)
alloc(fo4_infinite_power_armor_core_mem,0x1000,fo4_infinite_power_armor_core_site)
label(fo4_infinite_power_armor_core_return)
label(fo4_infinite_power_armor_core_code)

fo4_infinite_power_armor_core_mem:
  movaps xmm8,xmm0
  call qword ptr [rax+0x38]
  test rax,rax
  je fo4_infinite_power_armor_core_code
  cmp rax,rcx
  jne fo4_infinite_power_armor_core_code
  mov dword ptr [rcx+0x8],0x0

fo4_infinite_power_armor_core_code:
  jmp fo4_infinite_power_armor_core_return

fo4_infinite_power_armor_core_site:
  jmp fo4_infinite_power_armor_core_mem
  nop 0x2
fo4_infinite_power_armor_core_return:
registersymbol(fo4_infinite_power_armor_core_site)

[DISABLE]
fo4_infinite_power_armor_core_site:
  db 44 0F 28 C0 FF 50 38
unregistersymbol(fo4_infinite_power_armor_core_site)
dealloc(fo4_infinite_power_armor_core_mem)
