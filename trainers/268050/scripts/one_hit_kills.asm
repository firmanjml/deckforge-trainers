[ENABLE]
aobscanmodule(tew_one_hit_kills_site,evilwithin.exe,F3 0F 10 81 ?? ?? 00 00 0F 2F C1 77 ?? 0F 28 ?? F3 0F 11 89 ?? ?? 00 00 C3)
assert(tew_one_hit_kills_site,F3 0F 10 81 ?? ?? 00 00)
alloc(tew_one_hit_kills_mem,0x1000,tew_one_hit_kills_site)
label(tew_one_hit_kills_code)
label(tew_one_hit_kills_return)
label(tew_one_hit_kills_saved)
label(tew_lethal_health)

tew_one_hit_kills_mem:
  readmem(tew_one_hit_kills_site,8)
  push rax
  push rdx
  mov rax,[rcx+0x18]
  test rax,rax
  je tew_one_hit_kills_code
  mov rax,[rax+8]
  test rax,rax
  je tew_one_hit_kills_code
  mov rdx,0x796D656E652F6961 // "ai/enemy"
  cmp [rax],rdx
  jne tew_one_hit_kills_code
  comiss xmm0,xmm1
  jbe tew_one_hit_kills_code
  movss xmm1,dword ptr [tew_lethal_health]

tew_one_hit_kills_code:
  pop rdx
  pop rax
  jmp tew_one_hit_kills_return

tew_one_hit_kills_saved:
  readmem(tew_one_hit_kills_site,8)

align 0x10
tew_lethal_health:
  dd 0xC479C000

tew_one_hit_kills_site:
  jmp tew_one_hit_kills_mem
  nop 0x3
tew_one_hit_kills_return:

registersymbol(tew_one_hit_kills_site)
registersymbol(tew_one_hit_kills_saved)

[DISABLE]
tew_one_hit_kills_site:
  readmem(tew_one_hit_kills_saved,8)

unregistersymbol(tew_one_hit_kills_saved)
unregistersymbol(tew_one_hit_kills_site)
dealloc(tew_one_hit_kills_mem)
