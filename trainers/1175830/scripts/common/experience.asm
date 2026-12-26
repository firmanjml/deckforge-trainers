[ENABLE]
aobscanmodule(lom_experience_site,Legend of Mana.exe,41 89 D3 83 FE 03 0F 8D ?? ?? 00 00)
assert(lom_experience_site,41 89 D3 83 FE 03)
alloc(lom_experience_mem,0x1000,lom_experience_site)
label(lom_exp_infinite_check)
label(lom_experience_code)
label(lom_experience_return)
label(lom_experience_saved)
label(lom_exp_multiplier)
label(lom_infinite_exp)

lom_experience_mem:
  cmp dword ptr [lom_exp_multiplier],0
  je lom_exp_infinite_check
  push rdx
  fild dword ptr [rsp]
  fmul dword ptr [lom_exp_multiplier]
  fistp dword ptr [rsp]
  pop rdx

lom_exp_infinite_check:
  cmp dword ptr [lom_infinite_exp],1
  jne lom_experience_code
  mov edx,0xF423F

lom_experience_code:
  readmem(lom_experience_site,6)
  jmp lom_experience_return

lom_experience_saved:
  readmem(lom_experience_site,6)

align 0x10
lom_exp_multiplier:
  dd 0

lom_infinite_exp:
  dd 0

lom_experience_site:
  jmp lom_experience_mem
  nop 0x1
lom_experience_return:

registersymbol(lom_experience_site)
registersymbol(lom_experience_saved)
registersymbol(lom_exp_multiplier)
registersymbol(lom_infinite_exp)

[DISABLE]
lom_experience_site:
  readmem(lom_experience_saved,6)

unregistersymbol(lom_infinite_exp)
unregistersymbol(lom_exp_multiplier)
unregistersymbol(lom_experience_saved)
unregistersymbol(lom_experience_site)
dealloc(lom_experience_mem)
