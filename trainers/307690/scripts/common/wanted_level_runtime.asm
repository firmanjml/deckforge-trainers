[ENABLE]
aobscanmodule(sd_wanted_level_hook_site,SDHDShip.exe,48 63 D2 F3 0F 10 84 90 ?? 05 00 00 C3)
assert(sd_wanted_level_hook_site,48 63 D2 F3 0F 10 84 90 ?? 05 00 00)
alloc(sd_wanted_level_hook_mem,0x1000,sd_wanted_level_hook_site)
label(sd_wanted_level_hook_return)
label(sd_wanted_level_hook_saved)
label(sd_wanted_level_hook_code)
label(sd_wanted_level)

sd_wanted_level_hook_mem:
  push rax
  movsxd rdx,edx
  lea rax,[rax+rdx*4]
  db 48 8D 80 // lea rax,[rax+s1]
  readmem(sd_wanted_level_hook_site+0x8,4)
  cmp edx,0x29
  jne sd_wanted_level_hook_code
  cmp dword ptr [sd_wanted_level],0x1
  jne sd_wanted_level_hook_code
  mov dword ptr [rax],0x0

sd_wanted_level_hook_code:
  movss xmm0,[rax]
  pop rax
  jmp sd_wanted_level_hook_return

align 0x10
sd_wanted_level:
  dd 0

sd_wanted_level_hook_saved:
  readmem(sd_wanted_level_hook_site,12)

sd_wanted_level_hook_site:
  jmp sd_wanted_level_hook_mem
  nop 0x7
sd_wanted_level_hook_return:
registersymbol(sd_wanted_level_hook_site)
registersymbol(sd_wanted_level_hook_saved)
registersymbol(sd_wanted_level)

[DISABLE]
sd_wanted_level_hook_site:
  readmem(sd_wanted_level_hook_saved,12)
unregistersymbol(sd_wanted_level)
unregistersymbol(sd_wanted_level_hook_saved)
unregistersymbol(sd_wanted_level_hook_site)
dealloc(sd_wanted_level_hook_mem)
