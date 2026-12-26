[ENABLE]
aobscanmodule(di2_items_dont_decrease_site,DeadIsland-Win64-Shipping.exe,44 2B C5 45 85 C0 ?? 0F 4E ?? ?? 89 ?? 20)
assert(di2_items_dont_decrease_site,44 2B C5 45 85 C0)
alloc(di2_items_dont_decrease_mem,0x1000,di2_items_dont_decrease_site)
label(di2_items_dont_decrease_return)
label(di2_items_dont_decrease_code)

di2_items_dont_decrease_mem:
  cmp r8d,0x1
  jle di2_items_dont_decrease_code
  add r8d,ebp

di2_items_dont_decrease_code:
  sub r8d,ebp
  test r8d,r8d
  jmp di2_items_dont_decrease_return

di2_items_dont_decrease_site:
  jmp di2_items_dont_decrease_mem
  nop 0x1
di2_items_dont_decrease_return:
registersymbol(di2_items_dont_decrease_site)

[DISABLE]
di2_items_dont_decrease_site:
  db 44 2B C5 45 85 C0
unregistersymbol(di2_items_dont_decrease_site)
dealloc(di2_items_dont_decrease_mem)
