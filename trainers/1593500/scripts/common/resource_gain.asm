[ENABLE]
aobscanmodule(gow_resource_gain_site,GoW.exe,41 8B D4 48 8B CF 88 ?? ?? ?? E8 ?? ?? ?? ?? ?? 8B ?? ?? 8B)
assert(gow_resource_gain_site,41 8B D4 48 8B CF)
alloc(gow_resource_gain_mem,0x1000,gow_resource_gain_site)
label(gow_resource_gain_xp)
label(gow_resource_gain_apply)
label(gow_resource_gain_code)
label(gow_resource_gain_return)
label(gow_resource_gain_saved)
label(gow_hacksilver_multiplier)
label(gow_xp_multiplier)

gow_resource_gain_mem:
  push rax
  push rbx
  test r12d,r12d
  jle gow_resource_gain_code
  mov rax,[rdi+0x28]
  test rax,rax
  je gow_resource_gain_code
  mov rax,[rax]
  test rax,rax
  je gow_resource_gain_code
  mov rbx,0x766C69736B636148 // "Hacksilv"
  cmp [rax],rbx
  jne gow_resource_gain_xp
  cmp word ptr [rax+8],0x7265
  jne gow_resource_gain_xp
  cmp byte ptr [rax+0xA],0
  jne gow_resource_gain_code
  mov rbx,gow_hacksilver_multiplier
  jmp gow_resource_gain_apply

gow_resource_gain_xp:
  mov rbx,0x58796D6F6E6F6345 // "EconomyX"
  cmp [rax],rbx
  jne gow_resource_gain_code
  cmp word ptr [rax+8],0x0050
  jne gow_resource_gain_code
  cmp dword ptr [rdi+0x20],0
  je gow_resource_gain_code
  mov rbx,gow_xp_multiplier

gow_resource_gain_apply:
  cmp dword ptr [rbx],0
  jle gow_resource_gain_code
  push r12
  fild dword ptr [rsp]
  fmul dword ptr [rbx]
  fistp dword ptr [rsp]
  pop r12

gow_resource_gain_code:
  pop rbx
  pop rax
  readmem(gow_resource_gain_site,6)
  jmp gow_resource_gain_return

gow_resource_gain_saved:
  readmem(gow_resource_gain_site,6)

align 0x10
gow_hacksilver_multiplier:
  dd 0

gow_xp_multiplier:
  dd 0

gow_resource_gain_site:
  jmp gow_resource_gain_mem
  nop 0x1
gow_resource_gain_return:

registersymbol(gow_resource_gain_site)
registersymbol(gow_resource_gain_saved)
registersymbol(gow_hacksilver_multiplier)
registersymbol(gow_xp_multiplier)

[DISABLE]
gow_resource_gain_site:
  readmem(gow_resource_gain_saved,6)

unregistersymbol(gow_xp_multiplier)
unregistersymbol(gow_hacksilver_multiplier)
unregistersymbol(gow_resource_gain_saved)
unregistersymbol(gow_resource_gain_site)
dealloc(gow_resource_gain_mem)
