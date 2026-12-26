[ENABLE]
aobscanmodule(lom_max_st_meter_site,Legend of Mana.exe,0F B7 46 48 B9 FF 00 00 00 66 ?? ?? 75 ?? F6)
assert(lom_max_st_meter_site,0F B7 46 48 B9 FF 00 00 00)
alloc(lom_max_st_meter_mem,0x1000,lom_max_st_meter_site)
label(lom_max_st_meter_return)
label(lom_max_st_meter_saved)

lom_max_st_meter_mem:
  mov eax,0xFF
  mov [rsi+0x48],ax
  mov ecx,0xFF
  jmp lom_max_st_meter_return

lom_max_st_meter_saved:
  readmem(lom_max_st_meter_site,9)

lom_max_st_meter_site:
  jmp lom_max_st_meter_mem
  nop 0x4
lom_max_st_meter_return:

registersymbol(lom_max_st_meter_site)
registersymbol(lom_max_st_meter_saved)

[DISABLE]
lom_max_st_meter_site:
  readmem(lom_max_st_meter_saved,9)

unregistersymbol(lom_max_st_meter_saved)
unregistersymbol(lom_max_st_meter_site)
dealloc(lom_max_st_meter_mem)
