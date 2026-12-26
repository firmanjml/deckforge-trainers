[ENABLE]
aobscanmodule(ah_damage_hook_scan,AtomicHeart-Win64-Shipping.exe,F3 0F 10 8C 24 ?? ?? 00 00 48 85 C0 49 8B CE 4C 0F 45 C0 ?? 8B ?? ?? ?? 85)
aobscanregion(ah_damage_hook_site,ah_damage_hook_scan+0x9,ah_damage_hook_scan+0xE,48 85 C0 49 8B CE)
assert(ah_damage_hook_site,48 85 C0 49 8B CE)
alloc(ah_damage_hook_mem,0x1000,ah_damage_hook_site)
label(ah_damage_hook_return)
label(ah_damage_hook_notplayer)
label(ah_damage_hook_code)
label(ah_dmg)
label(ah_dmgmul)
label(ah_defmul)

ah_damage_hook_mem:
  push rax
  mov rax,ah_player
  cmp [rax],r14
  jne ah_damage_hook_notplayer
  cmp dword ptr [ah_defmul],0x0
  je ah_damage_hook_code
  divss xmm1,[ah_defmul]
  jmp ah_damage_hook_code

ah_damage_hook_notplayer:
  cmp dword ptr [ah_dmgmul],0x0
  je @f
  mulss xmm1,[ah_dmgmul]
@@:
  cmp dword ptr [ah_dmg],0x1
  jne ah_damage_hook_code
  mov eax,#9999999
  cvtsi2ss xmm1,eax

ah_damage_hook_code:
  pop rax
  test rax,rax
  mov rcx,r14
  jmp ah_damage_hook_return

align 0x10
ah_dmg:
  dd 0

ah_dmgmul:
  dd 0

ah_defmul:
  dd 0

ah_damage_hook_site:
  jmp ah_damage_hook_mem
  nop 0x1
ah_damage_hook_return:
registersymbol(ah_damage_hook_site)
registersymbol(ah_dmg)
registersymbol(ah_dmgmul)
registersymbol(ah_defmul)

[DISABLE]
ah_damage_hook_site:
  db 48 85 C0 49 8B CE
unregistersymbol(ah_defmul)
unregistersymbol(ah_dmgmul)
unregistersymbol(ah_dmg)
unregistersymbol(ah_damage_hook_site)
dealloc(ah_damage_hook_mem)
