[ENABLE]
aobscanmodule(gow_resources_site,GoW.exe,83 7C 37 30 00 ?? ?? ?? ?? 0F 8C ?? ?? 00 00)
assert(gow_resources_site,83 7C 37 30 00)
alloc(gow_resources_mem,0x1000,gow_resources_site)
label(gow_resources_xp)
label(gow_resources_apply)
label(gow_resources_code)
label(gow_resources_return)
label(gow_resources_saved)
label(gow_hacksilver_amount)
label(gow_xp_amount)

gow_resources_mem:
  push rax
  push rbx
  mov rax,[rsi+rdi+0x28]
  test rax,rax
  je gow_resources_code
  mov rax,[rax]
  test rax,rax
  je gow_resources_code
  mov rbx,0x766C69736B636148 // "Hacksilv"
  cmp [rax],rbx
  jne gow_resources_xp
  cmp word ptr [rax+8],0x7265
  jne gow_resources_xp
  cmp byte ptr [rax+0xA],0
  jne gow_resources_code
  mov ebx,[gow_hacksilver_amount]
  jmp gow_resources_apply

gow_resources_xp:
  mov rbx,0x58796D6F6E6F6345 // "EconomyX"
  cmp [rax],rbx
  jne gow_resources_code
  cmp word ptr [rax+8],0x0050
  jne gow_resources_code
  mov ebx,[gow_xp_amount]

gow_resources_apply:
  test ebx,ebx
  jle gow_resources_code
  mov [rsi+rdi+0x30],ebx

gow_resources_code:
  pop rbx
  pop rax
  readmem(gow_resources_site,5)
  jmp gow_resources_return

gow_resources_saved:
  readmem(gow_resources_site,5)

align 0x10
gow_hacksilver_amount:
  dd 0

gow_xp_amount:
  dd 0

gow_resources_site:
  jmp gow_resources_mem
gow_resources_return:

registersymbol(gow_resources_site)
registersymbol(gow_resources_saved)
registersymbol(gow_hacksilver_amount)
registersymbol(gow_xp_amount)

[DISABLE]
gow_resources_site:
  readmem(gow_resources_saved,5)

unregistersymbol(gow_xp_amount)
unregistersymbol(gow_hacksilver_amount)
unregistersymbol(gow_resources_saved)
unregistersymbol(gow_resources_site)
dealloc(gow_resources_mem)
