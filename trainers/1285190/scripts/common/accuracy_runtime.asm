[ENABLE]
aobscanmodule(bl4_accuracy_hook_scan,Borderlands4.exe,74 ?? 80 B8 ?? ?? 00 00 03 75 ?? 0F 28 ?? E8 ?? ?? ?? ?? ?? 85 ?? 75)
aobscanregion(bl4_accuracy_hook_site,bl4_accuracy_hook_scan+0x2,bl4_accuracy_hook_scan+0x8,80 B8 ?? ?? 00 00 03)
assert(bl4_accuracy_hook_site,80 B8 ?? ?? 00 00 03)
alloc(bl4_accuracy_hook_mem,0x1000,bl4_accuracy_hook_site)
label(bl4_accuracy_hook_return)
label(bl4_accuracy_hook_saved)
label(bl4_accuracy_hook_code)
label(bl4_accuracy_hook_skip_code)
label(bl4_super_accuracy)

bl4_accuracy_hook_mem:
  cmp dword ptr [bl4_super_accuracy],0x0
  jne bl4_accuracy_hook_skip_code

bl4_accuracy_hook_code:
  db 80 B8 // cmp byte ptr [rax+s1],03
  readmem(bl4_accuracy_hook_scan+0x4,4)
  db 03

bl4_accuracy_hook_skip_code:
  jmp bl4_accuracy_hook_return

align 0x10
bl4_super_accuracy:
  dd 0

bl4_accuracy_hook_saved:
  readmem(bl4_accuracy_hook_site,7)

bl4_accuracy_hook_site:
  jmp bl4_accuracy_hook_mem
  nop 0x2
bl4_accuracy_hook_return:
registersymbol(bl4_accuracy_hook_site)
registersymbol(bl4_accuracy_hook_saved)
registersymbol(bl4_super_accuracy)

[DISABLE]
bl4_accuracy_hook_site:
  readmem(bl4_accuracy_hook_saved,7)
unregistersymbol(bl4_super_accuracy)
unregistersymbol(bl4_accuracy_hook_saved)
unregistersymbol(bl4_accuracy_hook_site)
dealloc(bl4_accuracy_hook_mem)
