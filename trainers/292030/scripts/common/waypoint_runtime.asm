[ENABLE]
aobscanmodule(w3_waypoint_hook_site,witcher3.exe,C5 F2 5C 54 0B 0C C5 ?? 5C ?? ?? 08 C5 ?? 59 ?? C5 ?? 59)
assert(w3_waypoint_hook_site,C5 F2 5C 54 0B 0C)
alloc(w3_waypoint_hook_mem,0x1000,w3_waypoint_hook_site)
label(w3_waypoint_hook_return)
label(w3_waypoint_hook_code)

w3_waypoint_hook_mem:
  push rsi
  mov rsi,w3_waypoint_x
  movss xmm2,[rbx+rcx+0x8]
  cvtss2sd xmm2,xmm2
  movsd [rsi],xmm2
  movss xmm2,[rbx+rcx+0xC]
  cvtss2sd xmm2,xmm2
  movsd [rsi+0x8],xmm2
  pop rsi

w3_waypoint_hook_code:
  db C5 F2 5C 54 0B 0C
  jmp w3_waypoint_hook_return

w3_waypoint_hook_site:
  jmp w3_waypoint_hook_mem
  nop 0x1
w3_waypoint_hook_return:
registersymbol(w3_waypoint_hook_site)

[DISABLE]
w3_waypoint_hook_site:
  db C5 F2 5C 54 0B 0C
unregistersymbol(w3_waypoint_hook_site)
dealloc(w3_waypoint_hook_mem)
