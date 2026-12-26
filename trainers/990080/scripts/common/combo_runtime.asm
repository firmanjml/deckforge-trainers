// Original bytes contain no relative branch and can be replayed verbatim.
[ENABLE]
aobscanmodule(hl_combat_combo_context,HogwartsLegacy.exe,80 FA 08 0F 84 ?? ?? 00 00 F3 0F 10 81 ?? ?? 00 00)
aobscanregion(hl_combat_combo_site,hl_combat_combo_context+9,hl_combat_combo_context+0x10,F3 0F 10 81 ?? ?? 00 00)
assert(hl_combat_combo_site,F3 0F 10 81 ?? ?? 00 00)
alloc(hl_combat_combo_mem,1024,hl_combat_combo_site)
label(hl_combat_combo_return)
label(hl_combat_combo_original)
label(hl_combat_combo_saved)
label(hl_combat_combo_enabled)
label(hl_combat_combo_998)
label(hl_combat_combo_9998)
label(hl_combat_combo_99998)
label(hl_combat_combo_add)
label(hl_combat_combo_convert)

hl_combat_combo_mem:
  pushfq
  cmp dword ptr [hl_combat_combo_enabled],1
  jne hl_combat_combo_original
  push rax
  push rdx
  mov edx,[hl_combat_combo_saved+4]
  cvtss2si eax,[rcx+rdx]
  cmp eax,#98
  jg hl_combat_combo_998
  mov eax,#98
  jmp hl_combat_combo_convert
hl_combat_combo_998:
  cmp eax,#998
  jg hl_combat_combo_9998
  mov eax,#998
  jmp hl_combat_combo_convert
hl_combat_combo_9998:
  cmp eax,#9998
  jg hl_combat_combo_99998
  mov eax,#9998
  jmp hl_combat_combo_convert
hl_combat_combo_99998:
  cmp eax,#99998
  jg hl_combat_combo_add
  mov eax,#99998
  jmp hl_combat_combo_convert
hl_combat_combo_add:
  add eax,#9999
hl_combat_combo_convert:
  cvtsi2ss xmm0,eax
  pop rdx
  pop rax
  popfq
  jmp hl_combat_combo_return
hl_combat_combo_original:
  popfq
hl_combat_combo_saved:
  readmem(hl_combat_combo_site,8)
  jmp hl_combat_combo_return

align 4
hl_combat_combo_enabled:
  dd 0

hl_combat_combo_site:
  jmp hl_combat_combo_mem
  nop 3
hl_combat_combo_return:
registersymbol(hl_combat_combo_site)
registersymbol(hl_combat_combo_saved)
registersymbol(hl_combat_combo_enabled)

[DISABLE]
hl_combat_combo_site:
  readmem(hl_combat_combo_saved,8)
unregistersymbol(hl_combat_combo_enabled)
unregistersymbol(hl_combat_combo_saved)
unregistersymbol(hl_combat_combo_site)
dealloc(hl_combat_combo_mem)
