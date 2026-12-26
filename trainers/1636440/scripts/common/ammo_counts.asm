[ENABLE]
alloc(sht_ammo_counts_mem,0x1000,sht_items_site)
label(sht_ammo_counts_entry)
label(sht_ammo_counts_original)
label(sht_ammo_counts_resume)
label(sht_ammo_counts_saved)
label(sht_ammo_counts_marker)

sht_ammo_counts_mem:
sht_ammo_counts_entry:
  cmp dword ptr [sht_infinite_ammo],1
  jne sht_ammo_counts_original
  sub rsp,0x28
  mov [sht_ammo_count_stack],rsp
  mov dword ptr [sht_ammo_count_active],1
  call sht_ammo_counts_original
  mov dword ptr [sht_ammo_count_active],0
  add rsp,0x28
  ret

sht_ammo_counts_original: // filled in by detour.lua
  nop 0x10
  jmp qword ptr [sht_ammo_counts_resume]

align 0x10
sht_ammo_counts_resume:
  dq 0

sht_ammo_counts_saved:
  dq 0,0

sht_ammo_counts_marker:
  db 44 46 D0 F1

registersymbol(sht_ammo_counts_entry)
registersymbol(sht_ammo_counts_original)
registersymbol(sht_ammo_counts_resume)
registersymbol(sht_ammo_counts_saved)
registersymbol(sht_ammo_counts_marker)

[DISABLE]
// Finds the jump that detour.lua wrote and puts the original code back.
aobscanmodule(sht_ammo_counts_site,Townfall-Win64-Shipping.exe,E9 ?? ?? ?? ?? 44 46 D0 F1)
sht_ammo_counts_site:
  readmem(sht_ammo_counts_saved,16)

unregistersymbol(sht_ammo_counts_marker)
unregistersymbol(sht_ammo_counts_saved)
unregistersymbol(sht_ammo_counts_resume)
unregistersymbol(sht_ammo_counts_original)
unregistersymbol(sht_ammo_counts_entry)
dealloc(sht_ammo_counts_mem)
