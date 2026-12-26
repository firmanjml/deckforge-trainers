[ENABLE]
aobscanmodule(cp_stat_id_site,Cyberpunk2077.exe,81 3B B1 06 00 00 74 ?? 8B 13 E8 ?? ?? ?? ?? 0F 28)
assert(cp_stat_id_site,81 3B B1 06 00 00)
alloc(cp_stat_id_mem,0x1000,cp_stat_id_site)
label(cp_stat_id_return)
label(cp_stat_id_code)
label(cp_isplayerspeed)
label(cp_isplayerweight)
label(cp_isusedcapacity)

cp_stat_id_mem:
  mov edx,[rbx]
  cmp edx,0x3CB
  jne @f
  mov dword ptr [cp_isplayerspeed],0x1
  jmp cp_stat_id_code
@@:
  cmp edx,0x190
  jne @f
  mov dword ptr [cp_isplayerweight],0x1
@@:
  cmp edx,0x346
  jne cp_stat_id_code
  mov dword ptr [cp_isusedcapacity],0x1

cp_stat_id_code:
  cmp dword ptr [rbx],0x6B1
  jmp cp_stat_id_return

align 0x10
cp_isplayerspeed:
  dd 0

cp_isplayerweight:
  dd 0

cp_isusedcapacity:
  dd 0

cp_stat_id_site:
  jmp cp_stat_id_mem
  nop 0x1
cp_stat_id_return:
registersymbol(cp_stat_id_site)
registersymbol(cp_isplayerspeed)
registersymbol(cp_isplayerweight)
registersymbol(cp_isusedcapacity)

[DISABLE]
cp_stat_id_site:
  db 81 3B B1 06 00 00
unregistersymbol(cp_isusedcapacity)
unregistersymbol(cp_isplayerweight)
unregistersymbol(cp_isplayerspeed)
unregistersymbol(cp_stat_id_site)
dealloc(cp_stat_id_mem)
