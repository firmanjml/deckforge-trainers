[ENABLE]
aobscanmodule(ac4_teleport_runtime_site,AC4BFSP.exe,0F 28 48 30 0F 28 D8 0F 55 D9 0F 57 E4)
assert(ac4_teleport_runtime_site,0F 28 48 30 0F 28 D8)
alloc(ac4_teleport_runtime_mem,0x1000,ac4_teleport_runtime_site)
label(ac4_teleport_runtime_at_1e)
label(ac4_teleport_runtime_at_6e)
label(ac4_teleport_runtime_return)
label(ac4_teleport)
label(ac4_saved_x)
label(ac4_saved_y)
label(ac4_saved_z)
label(ac4_saved_w)

ac4_teleport_runtime_mem:
  cmp dword ptr [ac4_teleport],1
  jne ac4_teleport_runtime_at_1e
  movaps xmm1,[eax+0x30]
  movups [ac4_saved_x],xmm1
  mov dword ptr [ac4_teleport],0

ac4_teleport_runtime_at_1e:
  cmp dword ptr [ac4_teleport],2
  jne ac4_teleport_runtime_at_6e
  cmp dword ptr [ac4_saved_x],0
  je ac4_teleport_runtime_at_6e
  movss xmm1,dword ptr [ac4_saved_x]
  movss dword ptr [eax+0x30],xmm1
  movss xmm1,dword ptr [ac4_saved_y]
  movss dword ptr [eax+0x34],xmm1
  movss xmm1,dword ptr [ac4_saved_z]
  push 0x40a00000
  addss xmm1,dword ptr [esp]
  add esp,4
  movss dword ptr [eax+0x38],xmm1
  mov dword ptr [ac4_teleport],0

ac4_teleport_runtime_at_6e:
  movaps xmm1,[eax+0x30]
  movaps xmm3,xmm0
  jmp ac4_teleport_runtime_return

align 0x10
ac4_teleport:
  dd 0

ac4_saved_x:
  dd 0

ac4_saved_y:
  dd 0

ac4_saved_z:
  dd 0

ac4_saved_w:
  dd 0

ac4_teleport_runtime_site:
  jmp ac4_teleport_runtime_mem
  nop 0x2
ac4_teleport_runtime_return:

registersymbol(ac4_teleport_runtime_site)
registersymbol(ac4_teleport)
registersymbol(ac4_saved_x)
registersymbol(ac4_saved_y)
registersymbol(ac4_saved_z)
registersymbol(ac4_saved_w)

[DISABLE]
ac4_teleport_runtime_site:
  db 0F 28 48 30 0F 28 D8

unregistersymbol(ac4_saved_w)
unregistersymbol(ac4_saved_z)
unregistersymbol(ac4_saved_y)
unregistersymbol(ac4_saved_x)
unregistersymbol(ac4_teleport)
unregistersymbol(ac4_teleport_runtime_site)
dealloc(ac4_teleport_runtime_mem)
