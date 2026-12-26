[ENABLE]
aobscanmodule(acbf_ship_weapon_scan,ACBlackFlag.exe,48 83 ?? ?? ?? 00 00 00 0F 84 ?? ?? 00 00 ?? ?? ?? ?? ?? ?? ?? ?? 48 8B 03 48 8B 40 30 0F B7)
aobscanregion(acbf_ship_weapon_site,acbf_ship_weapon_scan+0x16,acbf_ship_weapon_scan+0x1C,48 8B 03 48 8B 40 30)
assert(acbf_ship_weapon_site,48 8B 03 48 8B 40 30)
alloc(acbf_ship_weapon_mem,0x1000,acbf_ship_weapon_site)
label(acbf_ship_weapon_return)
label(acbf_ship_weapon_saved)
label(acbf_player_ship_weapon)
label(acbf_ship_instant_cooldown)
aobscanmodule(acbf_ship_cooldown_site,ACBlackFlag.exe,48 89 83 68 02 00 00 ?? 89 ?? ?? ?? 00 00 ?? 8B ?? ?? ?? 00 00 ?? 85 ?? ?? 0F 44)
assert(acbf_ship_cooldown_site,48 89 83 68 02 00 00)
alloc(acbf_ship_cooldown_mem,0x1000,acbf_ship_cooldown_site)
label(acbf_ship_cooldown_code)
label(acbf_ship_cooldown_return)
label(acbf_ship_cooldown_saved)

acbf_ship_weapon_mem:
  mov [acbf_player_ship_weapon],rbx
  readmem(acbf_ship_weapon_site,7)
  jmp acbf_ship_weapon_return

acbf_ship_weapon_saved:
  readmem(acbf_ship_weapon_site,7)

align 0x10
acbf_player_ship_weapon:
  dq 0

acbf_ship_instant_cooldown:
  dd 0


acbf_ship_cooldown_mem:
  push rdx
  mov rdx,[acbf_player_ship_weapon]
  cmp [rbx+0x250],rdx
  jne acbf_ship_cooldown_code
  cmp dword ptr [acbf_ship_instant_cooldown],1
  jne acbf_ship_cooldown_code
  add rax,0xF4240 // 1000000

acbf_ship_cooldown_code:
  pop rdx
  readmem(acbf_ship_cooldown_site,7)
  jmp acbf_ship_cooldown_return

acbf_ship_cooldown_saved:
  readmem(acbf_ship_cooldown_site,7)

acbf_ship_weapon_site:
  jmp acbf_ship_weapon_mem
  nop 0x2
acbf_ship_weapon_return:

acbf_ship_cooldown_site:
  jmp acbf_ship_cooldown_mem
  nop 0x2
acbf_ship_cooldown_return:

registersymbol(acbf_ship_weapon_site)
registersymbol(acbf_ship_weapon_saved)
registersymbol(acbf_player_ship_weapon)
registersymbol(acbf_ship_instant_cooldown)
registersymbol(acbf_ship_cooldown_site)
registersymbol(acbf_ship_cooldown_saved)

[DISABLE]
acbf_ship_weapon_site:
  readmem(acbf_ship_weapon_saved,7)

acbf_ship_cooldown_site:
  readmem(acbf_ship_cooldown_saved,7)

unregistersymbol(acbf_ship_instant_cooldown)
unregistersymbol(acbf_player_ship_weapon)
unregistersymbol(acbf_ship_weapon_saved)
unregistersymbol(acbf_ship_weapon_site)
unregistersymbol(acbf_ship_cooldown_saved)
unregistersymbol(acbf_ship_cooldown_site)
dealloc(acbf_ship_weapon_mem)
dealloc(acbf_ship_cooldown_mem)
