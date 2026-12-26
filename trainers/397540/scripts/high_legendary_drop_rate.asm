[ENABLE]
aobscanmodule(bl3_high_legendary_drop_rate_site,Borderlands3.exe,66 0F 6E C0 48 8D 85 ?? ?? 00 00 C7 45 ?? 01 00 00 00 48 89 ?? ?? C7 45 ?? FF FF FF FF)
assert(bl3_high_legendary_drop_rate_site,66 0F 6E C0 48 8D 85 ?? ?? 00 00)
alloc(bl3_high_legendary_drop_rate_mem,0x1000,bl3_high_legendary_drop_rate_site)
label(bl3_high_legendary_drop_rate_at_1e)
label(bl3_high_legendary_drop_rate_return)
label(bl3_high_legendary_drop_rate_saved)
label(bl3_legendary_roll)

bl3_high_legendary_drop_rate_mem:
  inc dword ptr [bl3_legendary_roll]
  cmp dword ptr [bl3_legendary_roll],3
  jl bl3_high_legendary_drop_rate_at_1e
  mov eax,0x7fff
  mov dword ptr [bl3_legendary_roll],0

bl3_high_legendary_drop_rate_at_1e:
  movd xmm0,eax
  db 48 8D 85 // lea rax, [rbp] <s1>
  readmem(bl3_high_legendary_drop_rate_site+0x7,2)
  db 00 00
  jmp bl3_high_legendary_drop_rate_return

bl3_high_legendary_drop_rate_saved:
  readmem(bl3_high_legendary_drop_rate_site,11)

align 0x10
bl3_legendary_roll:
  dd 0

bl3_high_legendary_drop_rate_site:
  jmp bl3_high_legendary_drop_rate_mem
  nop 0x6
bl3_high_legendary_drop_rate_return:

registersymbol(bl3_high_legendary_drop_rate_site)
registersymbol(bl3_high_legendary_drop_rate_saved)
registersymbol(bl3_legendary_roll)

[DISABLE]
bl3_high_legendary_drop_rate_site:
  readmem(bl3_high_legendary_drop_rate_saved,11)

unregistersymbol(bl3_legendary_roll)
unregistersymbol(bl3_high_legendary_drop_rate_saved)
unregistersymbol(bl3_high_legendary_drop_rate_site)
dealloc(bl3_high_legendary_drop_rate_mem)
