[ENABLE]
aobscanmodule(dlb_materials_runtime_site,gamedll_ph_x64_rwdi.dll,84 C0 74 06 FF C3 FF ?? EB ?? 03 5E 10)
assert(dlb_materials_runtime_site,84 C0 74 06 FF C3)
alloc(dlb_materials_runtime_mem,4096,dlb_materials_runtime_site)
label(dlb_materials_runtime_return)
label(dlb_materials_runtime_saved)
label(dlb_materials_runtime_second_range)
label(dlb_materials_runtime_material)
label(dlb_materials_runtime_pop)
label(dlb_materials_runtime_add)
label(dlb_materials_runtime_increment)
label(dlb_materials)

dlb_materials_runtime_mem:
test al,al
  jne dlb_materials_runtime_increment
  cmp dword ptr [dlb_materials],0
  jle dlb_materials_runtime_add
  push rdx
  mov rdx,[rsi+0x50]
  test rdx,rdx
  je dlb_materials_runtime_pop
  mov edx,[rdx+0x50]
  cmp edx,#257
  jb dlb_materials_runtime_second_range
  cmp edx,#273
  jbe dlb_materials_runtime_material
dlb_materials_runtime_second_range:
  cmp edx,#2865
  jb dlb_materials_runtime_pop
  cmp edx,#2869
  ja dlb_materials_runtime_pop
dlb_materials_runtime_material:
  mov edx,[dlb_materials]
  mov [rsi+0x10],edx
dlb_materials_runtime_pop:
  pop rdx
dlb_materials_runtime_add:
  jmp dlb_materials_runtime_site+0xA
dlb_materials_runtime_increment:
  inc ebx
  jmp dlb_materials_runtime_return

dlb_materials_runtime_saved:
  readmem(dlb_materials_runtime_site,6)

align 4
dlb_materials:
  dd 0

dlb_materials_runtime_site:
  jmp dlb_materials_runtime_mem
  nop 1
dlb_materials_runtime_return:
registersymbol(dlb_materials_runtime_site)
registersymbol(dlb_materials_runtime_saved)
registersymbol(dlb_materials)

[DISABLE]
dlb_materials_runtime_site:
  readmem(dlb_materials_runtime_saved,6)
unregistersymbol(dlb_materials)
unregistersymbol(dlb_materials_runtime_saved)
unregistersymbol(dlb_materials_runtime_site)
dealloc(dlb_materials_runtime_mem)
