// Shared hook for Infinite Health and Edit Max Health. Requires hl_player.
[ENABLE]
aobscanmodule(hl_combat_health_site,HogwartsLegacy.exe,F3 0F 10 81 A4 01 00 00 C3 0F 57 ?? C3)
aobscanmodule(hl_combat_max_health_guard,HogwartsLegacy.exe,F3 0F 10 81 18 0E 00 00 C3)
assert(hl_combat_health_site,F3 0F 10 81 A4 01 00 00)
assert(hl_combat_max_health_guard,F3 0F 10 81 18 0E 00 00 C3)
alloc(hl_combat_health_mem,1024,hl_combat_health_site)
label(hl_combat_health_return)
label(hl_combat_health_original)
label(hl_combat_health_refill)
label(hl_combat_health_enabled)
label(hl_combat_max_health)

hl_combat_health_mem:
  pushfq
  push rax
  mov rax,[hl_player]
  test rax,rax
  je hl_combat_health_original
  cmp [rcx+0x138],rax
  jne hl_combat_health_original
  mov eax,[hl_combat_max_health]
  test eax,eax
  jle hl_combat_health_refill
  mov [rcx+0xE18],eax
hl_combat_health_refill:
  cmp dword ptr [hl_combat_health_enabled],1
  jne hl_combat_health_original
  movss xmm0,[rcx+0xE18]
  addss xmm0,xmm0
  movss [rcx+0x1A4],xmm0
hl_combat_health_original:
  pop rax
  popfq
  movss xmm0,[rcx+0x1A4]
  jmp hl_combat_health_return

align 4
hl_combat_health_enabled:
  dd 0
hl_combat_max_health:
  dd (float)0.0

hl_combat_health_site:
  jmp hl_combat_health_mem
  nop 3
hl_combat_health_return:
registersymbol(hl_combat_health_site)
registersymbol(hl_combat_health_enabled)
registersymbol(hl_combat_max_health)

[DISABLE]
hl_combat_health_site:
  db F3 0F 10 81 A4 01 00 00
unregistersymbol(hl_combat_max_health)
unregistersymbol(hl_combat_health_enabled)
unregistersymbol(hl_combat_health_site)
dealloc(hl_combat_health_mem)
