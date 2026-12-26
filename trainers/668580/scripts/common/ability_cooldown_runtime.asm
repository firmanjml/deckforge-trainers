[ENABLE]
aobscanmodule(ah_ability_cooldown_hook_site,AtomicHeart-Win64-Shipping.exe,48 63 42 4C 49 03 C6 74 ?? F3 0F 10 40 0C)
assert(ah_ability_cooldown_hook_site,48 63 42 4C 49 03 C6)
alloc(ah_ability_cooldown_hook_mem,0x1000,ah_ability_cooldown_hook_site)
label(ah_ability_cooldown_hook_return)
label(ah_ability_cooldown_hook_code)
label(ah_ability_cooldown_hook_skipcode)
label(ah_abilitycd)

ah_ability_cooldown_hook_mem:
  cmp dword ptr [ah_abilitycd],0x1
  jne ah_ability_cooldown_hook_code
  mov rax,ah_isability
  cmp dword ptr [rax],0x1
  jne ah_ability_cooldown_hook_code
  mov dword ptr [rax],0x0
  movsxd rax,dword ptr [rdx+0x4C]
  add rax,r14
  je ah_ability_cooldown_hook_code
  mov dword ptr [rax+0x8],0x42C80000
  mov dword ptr [rax+0xC],0x42C80000
  jmp ah_ability_cooldown_hook_skipcode

ah_ability_cooldown_hook_code:
  movsxd rax,dword ptr [rdx+0x4C]
  add rax,r14

ah_ability_cooldown_hook_skipcode:
  jmp ah_ability_cooldown_hook_return

align 0x10
ah_abilitycd:
  dd 0

ah_ability_cooldown_hook_site:
  jmp ah_ability_cooldown_hook_mem
  nop 0x2
ah_ability_cooldown_hook_return:
registersymbol(ah_ability_cooldown_hook_site)
registersymbol(ah_abilitycd)

[DISABLE]
ah_ability_cooldown_hook_site:
  db 48 63 42 4C 49 03 C6
unregistersymbol(ah_abilitycd)
unregistersymbol(ah_ability_cooldown_hook_site)
dealloc(ah_ability_cooldown_hook_mem)
