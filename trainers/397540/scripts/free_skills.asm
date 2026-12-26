[ENABLE]
aobscanmodule(bl3_free_skills_site,Borderlands3.exe,44 8B 8E ?? ?? 00 00 45 85 C9 0F 8E ?? ?? 00 00 48 85 C9 0F 84 ?? ?? 00 00 48 8B ?? 48 85)
assert(bl3_free_skills_site,44 8B 8E ?? ?? 00 00)
alloc(bl3_free_skills_mem,0x1000,bl3_free_skills_site)
label(bl3_free_skills_return)
label(bl3_free_skills_saved)

bl3_free_skills_mem:
  mov r9d,1
  db 44 89 8E // mov dword ptr [rsi], r9d <s1>
  readmem(bl3_free_skills_site+0x3,2)
  db 00 00
  jmp bl3_free_skills_return

bl3_free_skills_saved:
  readmem(bl3_free_skills_site,7)

bl3_free_skills_site:
  jmp bl3_free_skills_mem
  nop 0x2
bl3_free_skills_return:

registersymbol(bl3_free_skills_site)
registersymbol(bl3_free_skills_saved)

[DISABLE]
bl3_free_skills_site:
  readmem(bl3_free_skills_saved,7)

unregistersymbol(bl3_free_skills_saved)
unregistersymbol(bl3_free_skills_site)
dealloc(bl3_free_skills_mem)
