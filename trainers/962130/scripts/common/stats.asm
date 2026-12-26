[ENABLE]
aobscanmodule(grd_stats_site,Maine-Win64-Shipping.exe,0F 2F B3 ?? 02 00 00 73 ?? 0F 2F ?? ?? ?? 00 00 0F 82 ?? ?? 00 00 0F 2F ?? ?? ?? 00 00)
aobscanmodule(grd_stats_ref,Maine-Win64-Shipping.exe,80 ?? ?? ?? 00 00 00 75 ?? 48 8B ?? ?? ?? 00 00 E8 ?? ?? ?? ?? 84 C0 74 ?? 48 8B ?? ?? ?? 00 00)
assert(grd_stats_site,0F 2F B3 ?? 02 00 00)
alloc(grd_stats_mem,0x1000,grd_stats_site)
label(grd_stats_at_27)
label(grd_stats_at_33)
label(grd_stats_at_3f)
label(grd_stats_return)
label(grd_stats_saved)
label(grd_no_hunger)
label(grd_no_thirst)
label(grd_infinite_oxygen)
label(grd_character)

grd_stats_mem:
  push rax
  push rcx
  db 48 8B 8B // mov rcx, qword ptr [rbx] <r1>
  readmem(grd_stats_ref+0xC,2)
  db 00 00
  mov qword ptr [grd_character],rcx
  db 48 8D 83 // lea rax, [rbx] <s1>
  readmem(grd_stats_site+0x3,2)
  db 00 00
  mov ecx,0x447a0000
  cmp dword ptr [grd_no_hunger],1
  jne grd_stats_at_27
  mov dword ptr [rax],ecx

grd_stats_at_27:
  cmp dword ptr [grd_no_thirst],1
  jne grd_stats_at_33
  mov dword ptr [rax+4],ecx

grd_stats_at_33:
  cmp dword ptr [grd_infinite_oxygen],1
  jne grd_stats_at_3f
  mov dword ptr [rax+8],ecx

grd_stats_at_3f:
  comiss xmm6,dword ptr [rax]
  pop rcx
  pop rax
  jmp grd_stats_return

grd_stats_saved:
  readmem(grd_stats_site,7)

align 0x10
grd_no_hunger:
  dd 0

grd_no_thirst:
  dd 0

grd_infinite_oxygen:
  dd 0

grd_character:
  dq 0

grd_stats_site:
  jmp grd_stats_mem
  nop 0x2
grd_stats_return:

registersymbol(grd_stats_site)
registersymbol(grd_stats_saved)
registersymbol(grd_no_hunger)
registersymbol(grd_no_thirst)
registersymbol(grd_infinite_oxygen)
registersymbol(grd_character)

[DISABLE]
grd_stats_site:
  readmem(grd_stats_saved,7)

unregistersymbol(grd_character)
unregistersymbol(grd_infinite_oxygen)
unregistersymbol(grd_no_thirst)
unregistersymbol(grd_no_hunger)
unregistersymbol(grd_stats_saved)
unregistersymbol(grd_stats_site)
dealloc(grd_stats_mem)
