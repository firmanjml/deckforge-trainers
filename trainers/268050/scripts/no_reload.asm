[ENABLE]
aobscanmodule(tew_no_reload_site,evilwithin.exe,8B 51 18 29 41 10 8B 41 10 85 D2 79)
assert(tew_no_reload_site,8B 51 18 29 41 10)
alloc(tew_no_reload_mem,0x1000,tew_no_reload_site)
label(tew_no_reload_code)
label(tew_no_reload_return)
label(tew_no_reload_saved)

tew_no_reload_mem:
  mov edx,[rcx+0x18]
  test edx,edx
  jle tew_no_reload_code
  mov [rcx+0x10],edx

tew_no_reload_code:
  jmp tew_no_reload_return

tew_no_reload_saved:
  readmem(tew_no_reload_site,6)

tew_no_reload_site:
  jmp tew_no_reload_mem
  nop 0x1
tew_no_reload_return:

registersymbol(tew_no_reload_site)
registersymbol(tew_no_reload_saved)

[DISABLE]
tew_no_reload_site:
  readmem(tew_no_reload_saved,6)

unregistersymbol(tew_no_reload_saved)
unregistersymbol(tew_no_reload_site)
dealloc(tew_no_reload_mem)
