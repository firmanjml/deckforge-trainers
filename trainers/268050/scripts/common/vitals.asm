[ENABLE]
aobscanmodule(tew_vitals_layout,evilwithin.exe,C7 ?? ?? ?? 00 00 00 C0 79 C4 C3 F3 0F 10 ?? ?? ?? 00 00 0F 2F ?? 77)
aobscanmodule(tew_vitals_site,evilwithin.exe,F3 0F 10 86 ?? ?? 00 00 F3 0F 10 ?? ?? ?? ?? ?? FF ?? 48 98 F3 0F 5E)
assert(tew_vitals_site,F3 0F 10 86 ?? ?? 00 00)
alloc(tew_vitals_mem,0x1000,tew_vitals_site)
label(tew_health_skip)
label(tew_vitals_code)
label(tew_vitals_return)
label(tew_vitals_saved)
label(tew_infinite_health)
label(tew_infinite_stamina)

tew_vitals_mem:
  cmp dword ptr [tew_infinite_health],1
  jne tew_health_skip
  db C7 86 // mov dword ptr [rsi+health offset],200.0
  readmem(tew_vitals_layout+0x2,4)
  db 00 00 48 43

tew_health_skip:
  cmp dword ptr [tew_infinite_stamina],1
  jne tew_vitals_code
  db C7 86 // mov dword ptr [rsi+fatigue offset],0
  readmem(tew_vitals_site+0x4,4)
  db 00 00 00 00

tew_vitals_code:
  readmem(tew_vitals_site,8)
  jmp tew_vitals_return

tew_vitals_saved:
  readmem(tew_vitals_site,8)

align 0x10
tew_infinite_health:
  dd 0

tew_infinite_stamina:
  dd 0

tew_vitals_site:
  jmp tew_vitals_mem
  nop 0x3
tew_vitals_return:

registersymbol(tew_vitals_site)
registersymbol(tew_vitals_saved)
registersymbol(tew_infinite_health)
registersymbol(tew_infinite_stamina)

[DISABLE]
tew_vitals_site:
  readmem(tew_vitals_saved,8)

unregistersymbol(tew_infinite_stamina)
unregistersymbol(tew_infinite_health)
unregistersymbol(tew_vitals_saved)
unregistersymbol(tew_vitals_site)
dealloc(tew_vitals_mem)
