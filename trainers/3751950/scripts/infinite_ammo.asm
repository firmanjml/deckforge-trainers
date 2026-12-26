[ENABLE]
aobscanmodule(acbf_ammo_site,ACBlackFlag.exe,45 85 C0 74 ?? ?? 8D ?? ?? ?? 8B ?? 08 ?? 8B ?? ?? ?? 00 00 ?? 8B)
aobscanmodule(acbf_quick_ammo_site,ACBlackFlag.exe,45 85 C0 74 ?? ?? 8D ?? 10 ?? ?? ?? ?? ?? ?? E8 ?? ?? ?? ?? ?? 8B)
assert(acbf_ammo_site,45 85 C0)
assert(acbf_quick_ammo_site,45 85 C0)
acbf_ammo_site:
  db 45 31 C0 // xor r8d,r8d

acbf_quick_ammo_site:
  db 45 31 C0 // xor r8d,r8d

registersymbol(acbf_ammo_site)
registersymbol(acbf_quick_ammo_site)

[DISABLE]
acbf_ammo_site:
  db 45 85 C0

acbf_quick_ammo_site:
  db 45 85 C0

unregistersymbol(acbf_quick_ammo_site)
unregistersymbol(acbf_ammo_site)
