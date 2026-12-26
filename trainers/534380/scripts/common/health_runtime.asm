[ENABLE]
aobscanmodule(dl2_health_runtime_site,gamedll_ph_x64_rwdi.dll,48 8B 03 48 8B CB 0F 28 ?? FF 90 ?? ?? 00 00 F3 0F 59 3D)
assert(dl2_health_runtime_site,48 8B 03 48 8B CB)
alloc(dl2_health_runtime_mem,4096,dl2_health_runtime_site)
label(dl2_health_runtime_done)
label(dl2_health_runtime_on)
label(dl2_health_runtime_pointer)
label(dl2_health_runtime_saved)
label(dl2_health_runtime_return)

dl2_health_runtime_mem:
mov [dl2_health_runtime_pointer],rbx
  pushfq
  cmp dword ptr [dl2_health_runtime_on],1
  jne dl2_health_runtime_done
  mov dword ptr [rbx+0x2C],0x461c3c00
dl2_health_runtime_done:
  popfq
  readmem(dl2_health_runtime_site,6)
  jmp dl2_health_runtime_return

align 8
dl2_health_runtime_on:
  dd 0
dl2_health_runtime_pointer:
  dq 0
dl2_health_runtime_saved:
  readmem(dl2_health_runtime_site,6)

dl2_health_runtime_site:
  jmp dl2_health_runtime_mem
  nop 1
dl2_health_runtime_return:

registersymbol(dl2_health_runtime_site)
registersymbol(dl2_health_runtime_saved)
registersymbol(dl2_health_runtime_on)
registersymbol(dl2_health_runtime_pointer)

[DISABLE]
dl2_health_runtime_site:
  readmem(dl2_health_runtime_saved,6)
unregistersymbol(dl2_health_runtime_pointer)
unregistersymbol(dl2_health_runtime_on)
unregistersymbol(dl2_health_runtime_saved)
unregistersymbol(dl2_health_runtime_site)
dealloc(dl2_health_runtime_mem)
