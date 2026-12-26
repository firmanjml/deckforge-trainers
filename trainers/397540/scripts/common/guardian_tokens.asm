[ENABLE]
aobscanmodule(bl3_guardian_tokens_site,Borderlands3.exe,4C 63 A0 ?? ?? 00 00 E8 ?? ?? ?? ?? ?? ?? ?? 44 89)
assert(bl3_guardian_tokens_site,4C 63 A0 ?? ?? 00 00)
alloc(bl3_guardian_tokens_mem,0x1000,bl3_guardian_tokens_site)
label(bl3_guardian_tokens_end)
label(bl3_guardian_tokens_return)
label(bl3_guardian_tokens_saved)
label(bl3_guardian_tokens)

bl3_guardian_tokens_mem:
  db 4C 63 A0 // movsxd r12, dword ptr [rax] <s1>
  readmem(bl3_guardian_tokens_site+0x3,2)
  db 00 00
  cmp dword ptr [bl3_guardian_tokens],-1
  je bl3_guardian_tokens_end
  mov r12d,dword ptr [bl3_guardian_tokens]
  db 44 89 A0 // mov dword ptr [rax], r12d <s1>
  readmem(bl3_guardian_tokens_site+0x3,2)
  db 00 00

bl3_guardian_tokens_end:
  jmp bl3_guardian_tokens_return

bl3_guardian_tokens_saved:
  readmem(bl3_guardian_tokens_site,7)

align 0x10
bl3_guardian_tokens:
  dd 0xFFFFFFFF

bl3_guardian_tokens_site:
  jmp bl3_guardian_tokens_mem
  nop 0x2
bl3_guardian_tokens_return:

registersymbol(bl3_guardian_tokens_site)
registersymbol(bl3_guardian_tokens_saved)
registersymbol(bl3_guardian_tokens)

[DISABLE]
bl3_guardian_tokens_site:
  readmem(bl3_guardian_tokens_saved,7)

unregistersymbol(bl3_guardian_tokens)
unregistersymbol(bl3_guardian_tokens_saved)
unregistersymbol(bl3_guardian_tokens_site)
dealloc(bl3_guardian_tokens_mem)
