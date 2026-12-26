[ENABLE]
aobscanmodule(ds2_weapon_site,DS2.exe,39 B2 ?? ?? 00 00 0F 86 ?? ?? 00 00 C5 ?? 10 ?? ?? C5 ?? 2F)
assert(ds2_weapon_site,39 B2 ?? ?? 00 00)
alloc(ds2_weapon_mem,0x1000,ds2_weapon_site)
label(ds2_weapon_end)
label(ds2_weapon_return)
label(ds2_weapon_saved)
label(ds2_held_weapon)
label(ds2_no_recoil)
label(ds2_infinite_ammo)
label(ds2_rapid_fire)
aobscanmodule(ds2_ammo_site,DS2.exe,45 2B C1 44 89 81 ?? ?? 00 00 C6 ?? ?? ?? 00 00 00 75 ?? C6 ?? ?? ?? 00 00 01)
assert(ds2_ammo_site,45 2B C1 44 89 81 ?? ?? 00)
alloc(ds2_ammo_mem,0x1000,ds2_ammo_site)
label(ds2_ammo_code)
label(ds2_ammo_end)
label(ds2_ammo_return)
label(ds2_ammo_saved)
aobscanmodule(ds2_fire_rate_scan,DS2.exe,48 8B CB E8 ?? ?? ?? ?? ?? ?? ?? ?? C5 F8 2F FE C5 78 28 C0 0F 86 ?? ?? 00 00)
aobscanregion(ds2_fire_rate_site,ds2_fire_rate_scan+0xC,ds2_fire_rate_scan+0x13,C5 F8 2F FE C5 78 28 C0)
assert(ds2_fire_rate_site,C5 F8 2F FE C5 78 28 C0)
alloc(ds2_fire_rate_mem,0x1000,ds2_fire_rate_site)
label(ds2_fire_rate_code)
label(ds2_fire_rate_return)
label(ds2_fire_rate_saved)
label(ds2_fire_interval)

ds2_weapon_mem:
  mov [ds2_held_weapon],rdx
  cmp dword ptr [ds2_no_recoil],1
  je ds2_weapon_end
  readmem(ds2_weapon_site,6)

ds2_weapon_end:
  jmp ds2_weapon_return

ds2_weapon_saved:
  readmem(ds2_weapon_site,6)

align 0x10
ds2_held_weapon:
  dq 0

ds2_no_recoil:
  dd 0

ds2_infinite_ammo:
  dd 0

ds2_rapid_fire:
  dd 0


ds2_ammo_mem:
  cmp dword ptr [ds2_infinite_ammo],1
  jne ds2_ammo_code
  cmp [ds2_held_weapon],rcx
  jne ds2_ammo_code
  db C7 81 // mov dword ptr [rcx+ammo offset],999
  readmem(ds2_ammo_site+0x6,4)
  db E7 03 00 00
  jmp ds2_ammo_end

ds2_ammo_code:
  readmem(ds2_ammo_site,9)

ds2_ammo_end:
  jmp ds2_ammo_return

ds2_ammo_saved:
  readmem(ds2_ammo_site,9)


ds2_fire_rate_mem:
  cmp dword ptr [ds2_rapid_fire],1
  jne ds2_fire_rate_code
  cmp [ds2_held_weapon],rbx
  jne ds2_fire_rate_code
  movss xmm0,dword ptr [ds2_fire_interval]

ds2_fire_rate_code:
  readmem(ds2_fire_rate_site,8)
  jmp ds2_fire_rate_return

ds2_fire_rate_saved:
  readmem(ds2_fire_rate_site,8)

align 0x10
ds2_fire_interval:
  dd 0x3CA3D70A

ds2_weapon_site:
  jmp ds2_weapon_mem
  nop 0x1
ds2_weapon_return:

ds2_ammo_site:
  jmp ds2_ammo_mem
  nop 0x4
ds2_ammo_return:

ds2_fire_rate_site:
  jmp ds2_fire_rate_mem
  nop 0x3
ds2_fire_rate_return:

registersymbol(ds2_weapon_site)
registersymbol(ds2_weapon_saved)
registersymbol(ds2_held_weapon)
registersymbol(ds2_no_recoil)
registersymbol(ds2_infinite_ammo)
registersymbol(ds2_rapid_fire)
registersymbol(ds2_ammo_site)
registersymbol(ds2_ammo_saved)
registersymbol(ds2_fire_rate_site)
registersymbol(ds2_fire_rate_saved)

[DISABLE]
ds2_weapon_site:
  readmem(ds2_weapon_saved,6)

ds2_ammo_site:
  readmem(ds2_ammo_saved,9)

ds2_fire_rate_site:
  readmem(ds2_fire_rate_saved,8)

unregistersymbol(ds2_rapid_fire)
unregistersymbol(ds2_infinite_ammo)
unregistersymbol(ds2_no_recoil)
unregistersymbol(ds2_held_weapon)
unregistersymbol(ds2_weapon_saved)
unregistersymbol(ds2_weapon_site)
unregistersymbol(ds2_ammo_saved)
unregistersymbol(ds2_ammo_site)
unregistersymbol(ds2_fire_rate_saved)
unregistersymbol(ds2_fire_rate_site)
dealloc(ds2_weapon_mem)
dealloc(ds2_ammo_mem)
dealloc(ds2_fire_rate_mem)
