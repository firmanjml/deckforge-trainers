[ENABLE]
aobscanmodule(bl3_action_skills_no_cooldown_site,Borderlands3.exe,48 8B 06 F3 0F 11 80 ?? ?? 00 00 48 8B ?? 8B ?? ?? ?? 00 00)
aobscanmodule(bl3_action_skills_no_cooldown_ref,Borderlands3.exe,F3 0F 11 ?? ?? ?? 00 00 45 84 C0 0F 85 ?? ?? ?? ?? 0F 2E ?? ?? ?? 00 00 75)
assert(bl3_action_skills_no_cooldown_site,48 8B 06 F3 0F 11 80 ?? ?? 00 00)
alloc(bl3_action_skills_no_cooldown_mem,0x1000,bl3_action_skills_no_cooldown_site)
label(bl3_action_skills_no_cooldown_at_11)
label(bl3_action_skills_no_cooldown_return)
label(bl3_action_skills_no_cooldown_saved)

bl3_action_skills_no_cooldown_mem:
  db 48 8D 81 // lea rax, [rcx] <r1>
  readmem(bl3_action_skills_no_cooldown_ref+0x4,2)
  db 00 00
  cmp dword ptr [rax],0
  je bl3_action_skills_no_cooldown_at_11
  fld dword ptr [rax+0xc]
  fstp dword ptr [rax]

bl3_action_skills_no_cooldown_at_11:
  mov rax,qword ptr [rsi]
  db F3 0F 11 80 // movss dword ptr [rax], xmm0 <s1>
  readmem(bl3_action_skills_no_cooldown_site+0x7,2)
  db 00 00
  jmp bl3_action_skills_no_cooldown_return

bl3_action_skills_no_cooldown_saved:
  readmem(bl3_action_skills_no_cooldown_site,11)

bl3_action_skills_no_cooldown_site:
  jmp bl3_action_skills_no_cooldown_mem
  nop 0x6
bl3_action_skills_no_cooldown_return:

registersymbol(bl3_action_skills_no_cooldown_site)
registersymbol(bl3_action_skills_no_cooldown_saved)

[DISABLE]
bl3_action_skills_no_cooldown_site:
  readmem(bl3_action_skills_no_cooldown_saved,11)

unregistersymbol(bl3_action_skills_no_cooldown_saved)
unregistersymbol(bl3_action_skills_no_cooldown_site)
dealloc(bl3_action_skills_no_cooldown_mem)
