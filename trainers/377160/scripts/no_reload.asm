[ENABLE]
aobscanmodule(fo4_no_reload_site,Fallout4.exe,84 C0 74 03 89 59 18 48 85 C9 74)
assert(fo4_no_reload_site,84 C0 74 03 89 59 18)
alloc(fo4_no_reload_mem,0x1000,fo4_no_reload_site)
label(fo4_no_reload_return)
label(fo4_no_reload_code)

fo4_no_reload_mem:
  test al,al
  je fo4_no_reload_code
  cmp ebx,[rcx+0x18]
  jl fo4_no_reload_code
  mov [rcx+0x18],ebx

fo4_no_reload_code:
  jmp fo4_no_reload_return

fo4_no_reload_site:
  jmp fo4_no_reload_mem
  nop 0x2
fo4_no_reload_return:
registersymbol(fo4_no_reload_site)

[DISABLE]
fo4_no_reload_site:
  db 84 C0 74 03 89 59 18
unregistersymbol(fo4_no_reload_site)
dealloc(fo4_no_reload_mem)
