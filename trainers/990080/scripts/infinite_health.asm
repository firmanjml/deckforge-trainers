// The max-health getter scan guards the embedded source's fixed 0xE18 offset.
// Refill only the captured player's health; preserve the original load and flags.

[ENABLE]
aobscanmodule(hl_health_site,HogwartsLegacy.exe,F3 0F 10 81 A4 01 00 00 C3 0F 57 ?? C3)
aobscanmodule(hl_max_health_guard,HogwartsLegacy.exe,F3 0F 10 81 18 0E 00 00 C3)
assert(hl_health_site,F3 0F 10 81 A4 01 00 00)
assert(hl_max_health_guard,F3 0F 10 81 18 0E 00 00 C3)
alloc(hl_health_mem,1024,hl_health_site)
label(hl_health_original)
label(hl_health_return)

hl_health_mem:
  pushfq
  push rax
  mov rax,[hl_player]
  test rax,rax
  je hl_health_original
  cmp [rcx+0x138],rax
  jne hl_health_original
  movss xmm0,[rcx+0xE18]
  addss xmm0,xmm0
  movss [rcx+0x1A4],xmm0

hl_health_original:
  pop rax
  popfq
  movss xmm0,[rcx+0x1A4]
  jmp hl_health_return

hl_health_site:
  jmp hl_health_mem
  nop 3
hl_health_return:

registersymbol(hl_health_site)

[DISABLE]
hl_health_site:
  db F3 0F 10 81 A4 01 00 00
unregistersymbol(hl_health_site)
dealloc(hl_health_mem)
