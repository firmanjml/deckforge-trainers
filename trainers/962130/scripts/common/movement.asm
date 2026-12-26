[ENABLE]
aobscanmodule(grd_movement_site,Maine-Win64-Shipping.exe,48 8B 83 ?? ?? 00 00 48 85 C0 74 ?? F6 80 ?? ?? 00 00 01 74 ?? F3 0F 59 B3 ?? ?? 00 00 48 8B)
assert(grd_movement_site,48 8B 83 ?? ?? 00 00)
alloc(grd_movement_mem,0x1000,grd_movement_site)
label(grd_movement_at_2b)
label(grd_movement_return)
label(grd_movement_saved)
label(grd_movement_speed)
label(grd_move_owner)

grd_movement_mem:
  mov rax,qword ptr [grd_character]
  cmp rax,rbx
  jne grd_movement_at_2b
  mov rax,qword ptr [rbx+0x20]
  push rax
  pop qword ptr [grd_move_owner]
  cmp dword ptr [grd_movement_speed],0
  je grd_movement_at_2b
  mulss xmm6,dword ptr [grd_movement_speed]

grd_movement_at_2b:
  db 48 8B 83 // mov rax, qword ptr [rbx] <s1>
  readmem(grd_movement_site+0x3,2)
  db 00 00
  jmp grd_movement_return

grd_movement_saved:
  readmem(grd_movement_site,7)

align 0x10
grd_movement_speed:
  dd 0

grd_move_owner:
  dq 0

grd_movement_site:
  jmp grd_movement_mem
  nop 0x2
grd_movement_return:

registersymbol(grd_movement_site)
registersymbol(grd_movement_saved)
registersymbol(grd_movement_speed)
registersymbol(grd_move_owner)

[DISABLE]
grd_movement_site:
  readmem(grd_movement_saved,7)

unregistersymbol(grd_move_owner)
unregistersymbol(grd_movement_speed)
unregistersymbol(grd_movement_saved)
unregistersymbol(grd_movement_site)
dealloc(grd_movement_mem)
