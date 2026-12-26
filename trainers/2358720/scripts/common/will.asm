[ENABLE]
aobscanmodule(bmw_will_site,b1-Win64-Shipping.exe,48 8B 40 20 4C 63 C0 ?? 8B ?? E8 ?? ?? ?? ?? ?? 8B ?? ?? ?? 8B)
assert(bmw_will_site,48 8B 40 20 4C 63 C0)
alloc(bmw_will_mem,0x1000,bmw_will_site)
label(bmw_will_code)
label(bmw_will_return)
label(bmw_will_saved)
label(bmw_will_amount)

bmw_will_mem:
  mov r8d,[bmw_will_amount]
  test r8d,r8d
  jle bmw_will_code
  mov dword ptr [bmw_will_amount],0
  mov [rax+0x20],r8d

bmw_will_code:
  readmem(bmw_will_site,7)
  jmp bmw_will_return

bmw_will_saved:
  readmem(bmw_will_site,7)

align 0x10
bmw_will_amount:
  dd 0

bmw_will_site:
  jmp bmw_will_mem
  nop 0x2
bmw_will_return:

registersymbol(bmw_will_site)
registersymbol(bmw_will_saved)
registersymbol(bmw_will_amount)

[DISABLE]
bmw_will_site:
  readmem(bmw_will_saved,7)

unregistersymbol(bmw_will_amount)
unregistersymbol(bmw_will_saved)
unregistersymbol(bmw_will_site)
dealloc(bmw_will_mem)
