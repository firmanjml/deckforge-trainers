[ENABLE]
aobscanmodule(grd_health_site,Maine-Win64-Shipping.exe,F3 0F 10 B1 ?? ?? 00 00 ?? 8B ?? ?? ?? 00 00 ?? 85 ?? 74 ?? ?? 03 E8 ?? ?? ?? ?? F3 0F 58)
assert(grd_health_site,F3 0F 10 B1 ?? ?? 00 00)
alloc(grd_health_mem,0x1000,grd_health_site)
label(grd_health_at_3d)
label(grd_health_at_63)
label(grd_health_at_67)
label(grd_health_return)
label(grd_health_saved)
label(grd_infinite_health)
label(grd_one_hit_kill)

grd_health_mem:
  push rax
  push rbx
  db 48 8D 81 // lea rax, [rcx] <s1>
  readmem(grd_health_site+0x4,2)
  db 00 00
  movss xmm6,dword ptr [rax]
  mov rbx,grd_move_owner
  mov rbx,qword ptr [rbx]
  cmp qword ptr [rcx+0x20],rbx
  jne grd_health_at_3d
  cmp dword ptr [grd_infinite_health],1
  jne grd_health_at_67
  mov dword ptr [rax+4],0
  jmp grd_health_at_67

grd_health_at_3d:
  cmp dword ptr [grd_one_hit_kill],1
  jne grd_health_at_67
  cvtss2si ebx,xmm6
  dec ebx
  cvtsi2ss xmm6,ebx
  comiss xmm6,dword ptr [rax+4]
  jbe grd_health_at_63
  movss dword ptr [rax+4],xmm6

grd_health_at_63:
  movss xmm6,dword ptr [rax]

grd_health_at_67:
  pop rbx
  pop rax
  jmp grd_health_return

grd_health_saved:
  readmem(grd_health_site,8)

align 0x10
grd_infinite_health:
  dd 0

grd_one_hit_kill:
  dd 0

grd_health_site:
  jmp grd_health_mem
  nop 0x3
grd_health_return:

registersymbol(grd_health_site)
registersymbol(grd_health_saved)
registersymbol(grd_infinite_health)
registersymbol(grd_one_hit_kill)

[DISABLE]
grd_health_site:
  readmem(grd_health_saved,8)

unregistersymbol(grd_one_hit_kill)
unregistersymbol(grd_infinite_health)
unregistersymbol(grd_health_saved)
unregistersymbol(grd_health_site)
dealloc(grd_health_mem)
