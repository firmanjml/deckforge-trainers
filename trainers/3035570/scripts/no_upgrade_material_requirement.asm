[ENABLE]
aobscanmodule(acm_no_upgrade_material_requirement_aobcraftreq,ACMirage.exe,8B 41 48 0F 57 C0 F3 0F 10 ?? ?? ?? ?? ?? 0F 57)
assert(acm_no_upgrade_material_requirement_aobcraftreq,8B 41 48 0F 57 C0)
alloc(acm_no_upgrade_material_requirement_newmem,$1000,acm_no_upgrade_material_requirement_aobcraftreq)
label(acm_no_upgrade_material_requirement_code)
label(acm_no_upgrade_material_requirement_return)

acm_no_upgrade_material_requirement_newmem:
acm_no_upgrade_material_requirement_code:
  xor eax,eax
  mov [rcx+48],eax
  xorps xmm0,xmm0
  jmp acm_no_upgrade_material_requirement_return

acm_no_upgrade_material_requirement_aobcraftreq:
  jmp acm_no_upgrade_material_requirement_newmem
  nop
acm_no_upgrade_material_requirement_return:
registersymbol(acm_no_upgrade_material_requirement_aobcraftreq)

[DISABLE]
acm_no_upgrade_material_requirement_aobcraftreq:
  db 8B 41 48 0F 57 C0
unregistersymbol(acm_no_upgrade_material_requirement_aobcraftreq)
dealloc(acm_no_upgrade_material_requirement_newmem)
