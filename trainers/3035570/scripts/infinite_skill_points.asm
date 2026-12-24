[ENABLE]
aobscanmodule(acm_infinite_skill_points_aobskillpts,ACMirage.exe,8B 41 10 8B 51 14 ?? ?? 73 ?? ?? C0 C3 ?? ?? C3)
assert(acm_infinite_skill_points_aobskillpts,8B 41 10 8B 51 14)
alloc(acm_infinite_skill_points_newmem,$1000,acm_infinite_skill_points_aobskillpts)
label(acm_infinite_skill_points_code)
label(acm_infinite_skill_points_return)

acm_infinite_skill_points_newmem:
  mov eax,#99
  xor edx,edx
  mov [rcx+10],eax
  mov [rcx+14],edx
acm_infinite_skill_points_code:
  jmp acm_infinite_skill_points_return

acm_infinite_skill_points_aobskillpts:
  jmp acm_infinite_skill_points_newmem
  nop
acm_infinite_skill_points_return:
registersymbol(acm_infinite_skill_points_aobskillpts)

[DISABLE]
acm_infinite_skill_points_aobskillpts:
  db 8B 41 10 8B 51 14
unregistersymbol(acm_infinite_skill_points_aobskillpts)
dealloc(acm_infinite_skill_points_newmem)
