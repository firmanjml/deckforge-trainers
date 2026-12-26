[ENABLE]
aobscanmodule(dlb_blueprint_runtime_site,gamedll_ph_x64_rwdi.dll,41 0F 48 C6 89 45 ?? E8 ?? ?? ?? ?? ?? 8B ?? ?? B9 ?? ?? 00 00 FF)
assert(dlb_blueprint_runtime_site,41 0F 48 C6 89 45 B3)
alloc(dlb_blueprint_runtime_mem,4096,dlb_blueprint_runtime_site)
label(dlb_blueprint_runtime_return)
label(dlb_blueprint_runtime_saved)

dlb_blueprint_runtime_mem:
mov eax,#9999
  readmem(dlb_blueprint_runtime_site+4,3)
  jmp dlb_blueprint_runtime_return

dlb_blueprint_runtime_saved:
  readmem(dlb_blueprint_runtime_site,7)



dlb_blueprint_runtime_site:
  jmp dlb_blueprint_runtime_mem
  nop 2
dlb_blueprint_runtime_return:
registersymbol(dlb_blueprint_runtime_site)
registersymbol(dlb_blueprint_runtime_saved)

[DISABLE]
dlb_blueprint_runtime_site:
  readmem(dlb_blueprint_runtime_saved,7)
unregistersymbol(dlb_blueprint_runtime_saved)
unregistersymbol(dlb_blueprint_runtime_site)
dealloc(dlb_blueprint_runtime_mem)
