[ENABLE]
aobscanmodule(bl4_glide_hook_site,Borderlands4.exe,F3 0F 10 B8 C8 00 00 00 F3 0F 5C ?? F3 0F 5E ?? ?? ?? ?? E8 ?? ?? ?? ?? ?? ?? ?? ?? 8B ?? ?? ?? 00 00 ?? 85)
assert(bl4_glide_hook_site,F3 0F 10 B8 C8 00 00 00)
alloc(bl4_glide_hook_mem,0x1000,bl4_glide_hook_site)
label(bl4_glide_hook_return)
label(bl4_glide_hook_code)
label(bl4_glide_duration)
label(bl4_glide_hook_min_value)

bl4_glide_hook_mem:
  cmp dword ptr [bl4_glide_duration],0x1
  jne bl4_glide_hook_code
  movss xmm7,[rax+0x30]
  subss xmm7,[bl4_glide_hook_min_value]
  movss [rax+0xC8],xmm7

bl4_glide_hook_code:
  movss xmm7,[rax+0xC8]
  jmp bl4_glide_hook_return

align 0x10
bl4_glide_duration:
  dd 0

align 0x10
bl4_glide_hook_min_value:
  dd (float)0.5

bl4_glide_hook_site:
  jmp bl4_glide_hook_mem
  nop 0x3
bl4_glide_hook_return:
registersymbol(bl4_glide_hook_site)
registersymbol(bl4_glide_duration)

[DISABLE]
bl4_glide_hook_site:
  db F3 0F 10 B8 C8 00 00 00
unregistersymbol(bl4_glide_duration)
unregistersymbol(bl4_glide_hook_site)
dealloc(bl4_glide_hook_mem)
