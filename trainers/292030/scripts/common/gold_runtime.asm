[ENABLE]
aobscanmodule(w3_gold_hook_site,witcher3.exe,49 03 FF 39 5F 58 75 ?? ?? 85 ?? 74)
assert(w3_gold_hook_site,49 03 FF 39 5F 58)
alloc(w3_gold_hook_mem,0x1000,w3_gold_hook_site)
label(w3_gold_hook_return)
label(w3_gold_hook_code)
label(w3_gold_hook_skip_code)
label(w3_money)

w3_gold_hook_mem:
  add rdi,r15
  cmp [rdi+0x58],ebx
  jne w3_gold_hook_skip_code
  push rdx
  mov edx,[w3_money]
  cmp edx,0x0
  jle w3_gold_hook_code
  cmp dword ptr [rdi+0x54],#100
  jle w3_gold_hook_code
  mov [rdi+0x54],edx

w3_gold_hook_code:
  pop rdx

w3_gold_hook_skip_code:
  cmp [rdi+0x58],ebx
  jmp w3_gold_hook_return

align 0x10
w3_money:
  dd 0

w3_gold_hook_site:
  jmp w3_gold_hook_mem
  nop 0x1
w3_gold_hook_return:
registersymbol(w3_gold_hook_site)
registersymbol(w3_money)

[DISABLE]
w3_gold_hook_site:
  db 49 03 FF 39 5F 58
unregistersymbol(w3_money)
unregistersymbol(w3_gold_hook_site)
dealloc(w3_gold_hook_mem)
