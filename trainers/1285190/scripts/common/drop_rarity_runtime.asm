[ENABLE]
aobscanmodule(bl4_drop_rarity_hook_site,Borderlands4.exe,25 FF 7F 00 00 F3 0F 2A ?? F3 0F 5E ?? ?? ?? ?? ?? F3 0F 59 07 ?? 8D ?? 18 01 00 00 8B ?? 28 01 00 00 85)
assert(bl4_drop_rarity_hook_site,25 FF 7F 00 00)
alloc(bl4_drop_rarity_hook_mem,0x1000,bl4_drop_rarity_hook_site)
label(bl4_drop_rarity_hook_return)
label(bl4_drop_rarity_hook_code)
label(bl4_drop_rarity)

bl4_drop_rarity_hook_mem:
  cmp dword ptr [bl4_drop_rarity],0x1
  jne bl4_drop_rarity_hook_code
  cmp dword ptr [rdi],0x42B40000
  jl bl4_drop_rarity_hook_code
  mov eax,0x7FFE

bl4_drop_rarity_hook_code:
  and eax,0x7FFF
  jmp bl4_drop_rarity_hook_return

align 0x10
bl4_drop_rarity:
  dd 0

bl4_drop_rarity_hook_site:
  jmp bl4_drop_rarity_hook_mem
bl4_drop_rarity_hook_return:
registersymbol(bl4_drop_rarity_hook_site)
registersymbol(bl4_drop_rarity)

[DISABLE]
bl4_drop_rarity_hook_site:
  db 25 FF 7F 00 00
unregistersymbol(bl4_drop_rarity)
unregistersymbol(bl4_drop_rarity_hook_site)
dealloc(bl4_drop_rarity_hook_mem)
