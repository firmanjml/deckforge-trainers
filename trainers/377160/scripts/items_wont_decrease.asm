[ENABLE]
aobscanmodule(fo4_items_wont_decrease_site,Fallout4.exe,45 8B 48 20 8B 51 10 44 03 CA 79 ?? 41)
assert(fo4_items_wont_decrease_site,45 8B 48 20 8B 51 10 44 03 CA)
alloc(fo4_items_wont_decrease_mem,0x1000,fo4_items_wont_decrease_site)
label(fo4_items_wont_decrease_return)
label(fo4_items_wont_decrease_code)

fo4_items_wont_decrease_mem:
  mov r9d,[r8+0x20]
  mov edx,[rcx+0x10]
  add r9d,edx
  pushfq
  jle fo4_items_wont_decrease_code
  cmp edx,0x0
  jge fo4_items_wont_decrease_code
  sub r9d,edx

fo4_items_wont_decrease_code:
  popfq
  jmp fo4_items_wont_decrease_return

fo4_items_wont_decrease_site:
  jmp fo4_items_wont_decrease_mem
  nop 0x5
fo4_items_wont_decrease_return:
registersymbol(fo4_items_wont_decrease_site)

[DISABLE]
fo4_items_wont_decrease_site:
  db 45 8B 48 20 8B 51 10 44 03 CA
unregistersymbol(fo4_items_wont_decrease_site)
dealloc(fo4_items_wont_decrease_mem)
