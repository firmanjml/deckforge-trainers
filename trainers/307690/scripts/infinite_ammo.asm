[ENABLE]
aobscanmodule(sd_infinite_ammo_scan,SDHDShip.exe,B8 01 00 00 00 C3 8B 44 82 5C C3 ?? C0 C3)
aobscanregion(sd_infinite_ammo_site,sd_infinite_ammo_scan+0x6,sd_infinite_ammo_scan+0xA,8B 44 82 5C C3)
assert(sd_infinite_ammo_site,8B 44 82 5C C3)
alloc(sd_infinite_ammo_mem,0x1000,sd_infinite_ammo_site)
label(sd_infinite_ammo_return)
label(sd_infinite_ammo_code)

sd_infinite_ammo_mem:
  push rbx
  mov rbx,sd_aobammo_return
  cmp [rsp+0x8],rbx
  pop rbx
  jne sd_infinite_ammo_code
  mov dword ptr [rdx+rax*4+0x5C],#999

sd_infinite_ammo_code:
  mov eax,[rdx+rax*4+0x5C]
  ret
  jmp sd_infinite_ammo_return

sd_infinite_ammo_site:
  jmp sd_infinite_ammo_mem
sd_infinite_ammo_return:
registersymbol(sd_infinite_ammo_site)

[DISABLE]
sd_infinite_ammo_site:
  db 8B 44 82 5C C3
unregistersymbol(sd_infinite_ammo_site)
dealloc(sd_infinite_ammo_mem)
