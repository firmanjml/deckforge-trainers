// hl_gear_slot_count is a requested total, 0 disables; source caps the bonus at 500.

[ENABLE]
aobscanmodule(hl_gear_site,HogwartsLegacy.exe,03 98 ?? ?? 00 00 48 8B ?? 24 ?? 48 85 ?? 74 ?? E8)
assert(hl_gear_site,03 98 ?? ?? 00 00)
alloc(hl_gear_mem,1024,hl_gear_site)
label(hl_gear_original)
label(hl_gear_done)
label(hl_gear_apply)
label(hl_gear_return)
label(hl_gear_slot_count)

hl_gear_mem:
  pushfq
  push rdx
  push rcx
  mov ecx,[hl_gear_slot_count]
  cmp ecx,0
  jle hl_gear_done
  sub ecx,ebx
  cmp ecx,0
  jl hl_gear_done
  cmp ecx,#500
  jle hl_gear_apply
  mov ecx,#500
hl_gear_apply:
  mov edx,[hl_gear_original+2]
  mov [rax+rdx],ecx
hl_gear_done:
  pop rcx
  pop rdx
  popfq
hl_gear_original:
  readmem(hl_gear_site,6)
  jmp hl_gear_return

align 4
hl_gear_slot_count:
  dd 0

hl_gear_site:
  jmp hl_gear_mem
  nop
hl_gear_return:
registersymbol(hl_gear_site)
registersymbol(hl_gear_original)
registersymbol(hl_gear_slot_count)

[DISABLE]
hl_gear_site:
  readmem(hl_gear_original,6)
unregistersymbol(hl_gear_slot_count)
unregistersymbol(hl_gear_original)
unregistersymbol(hl_gear_site)
dealloc(hl_gear_mem)
