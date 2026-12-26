[ENABLE]
aobscanmodule(bl2_reset_skills_site,Borderlands2.exe,8B 43 1C 8B CB 89 47 0C E8 ?? ?? ?? ?? 8B 4F 10)
assert(bl2_reset_skills_site,8B 43 1C 8B CB)
alloc(bl2_reset_skills_mem,0x1000,bl2_reset_skills_site)
label(bl2_reset_skills_return)

bl2_reset_skills_mem:
  mov dword ptr [ebx+0x1c],0
  mov eax,dword ptr [ebx+0x1c]
  mov ecx,ebx
  jmp bl2_reset_skills_return

bl2_reset_skills_site:
  jmp bl2_reset_skills_mem
bl2_reset_skills_return:

registersymbol(bl2_reset_skills_site)

[DISABLE]
bl2_reset_skills_site:
  db 8B 43 1C 8B CB

unregistersymbol(bl2_reset_skills_site)
dealloc(bl2_reset_skills_mem)
