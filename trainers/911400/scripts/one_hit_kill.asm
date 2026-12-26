[ENABLE]
aobscanmodule(ac3_one_hit_kill_site,ACIII.exe,66 89 9F ?? ?? 00 00 85 DB 79 ?? 8B 15 ?? ?? ?? ?? ?? ?? C0 48 8B)
assert(ac3_one_hit_kill_site,66 89 9F ?? ?? 00 00)
alloc(ac3_one_hit_kill_mem,0x1000,ac3_one_hit_kill_site)
label(ac3_one_hit_kill_at_18)
label(ac3_one_hit_kill_return)
label(ac3_one_hit_kill_saved)

ac3_one_hit_kill_mem:
  push rax
  db 48 8D 87 // lea rax, [rdi] <s1>
  readmem(ac3_one_hit_kill_site+0x3,2)
  db 00 00
  cmp bx,word ptr [rax]
  jge ac3_one_hit_kill_at_18
  cmp bx,word ptr [rax+2]
  je ac3_one_hit_kill_at_18
  mov ebx,0xffffffff

ac3_one_hit_kill_at_18:
  mov word ptr [rax],bx
  pop rax
  jmp ac3_one_hit_kill_return

ac3_one_hit_kill_saved:
  readmem(ac3_one_hit_kill_site,7)

ac3_one_hit_kill_site:
  jmp ac3_one_hit_kill_mem
  nop 0x2
ac3_one_hit_kill_return:

registersymbol(ac3_one_hit_kill_site)
registersymbol(ac3_one_hit_kill_saved)

[DISABLE]
ac3_one_hit_kill_site:
  readmem(ac3_one_hit_kill_saved,7)

unregistersymbol(ac3_one_hit_kill_saved)
unregistersymbol(ac3_one_hit_kill_site)
dealloc(ac3_one_hit_kill_mem)
