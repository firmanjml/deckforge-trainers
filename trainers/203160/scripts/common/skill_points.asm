[ENABLE]
aobscanmodule(tr_skill_points_site,TombRaider.exe,8B 40 14 8B 80 6C 23 00 00 C3)
assert(tr_skill_points_site,8B 40 14 8B 80 6C 23 00 00)
alloc(tr_skill_points_mem,0x1000,tr_skill_points_site)
label(tr_skill_points_code)
label(tr_skill_points_return)
label(tr_skill_points_saved)
label(tr_skill_point_amount)

tr_skill_points_mem:
  mov eax,[eax+0x14]
  push edx
  mov edx,[tr_skill_point_amount]
  test edx,edx
  jle tr_skill_points_code
  mov [eax+0x236C],edx

tr_skill_points_code:
  pop edx
  mov eax,[eax+0x236C]
  jmp tr_skill_points_return

tr_skill_points_saved:
  readmem(tr_skill_points_site,9)

align 0x10
tr_skill_point_amount:
  dd 0

tr_skill_points_site:
  jmp tr_skill_points_mem
  nop 0x4
tr_skill_points_return:

registersymbol(tr_skill_points_site)
registersymbol(tr_skill_points_saved)
registersymbol(tr_skill_point_amount)

[DISABLE]
tr_skill_points_site:
  readmem(tr_skill_points_saved,9)

unregistersymbol(tr_skill_point_amount)
unregistersymbol(tr_skill_points_saved)
unregistersymbol(tr_skill_points_site)
dealloc(tr_skill_points_mem)
