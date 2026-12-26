[ENABLE]
aobscanmodule(fo4_ammo_pointer_hook_scan,Fallout4.exe,EB ?? 48 8B D3 49 8B CF E8 ?? ?? ?? ?? 8B ?? 48 8B)
aobscanregion(fo4_ammo_pointer_hook_site,fo4_ammo_pointer_hook_scan+0x2,fo4_ammo_pointer_hook_scan+0x7,48 8B D3 49 8B CF)
assert(fo4_ammo_pointer_hook_site,48 8B D3 49 8B CF)
alloc(fo4_ammo_pointer_hook_mem,0x1000,fo4_ammo_pointer_hook_site)
label(fo4_ammo_pointer_hook_return)
label(fo4_ammo_pointer_hook_code)
label(fo4_ammo_ptr)

fo4_ammo_pointer_hook_mem:
  mov [fo4_ammo_ptr],rbx

fo4_ammo_pointer_hook_code:
  mov rdx,rbx
  mov rcx,r15
  jmp fo4_ammo_pointer_hook_return

align 0x10
fo4_ammo_ptr:
  dq 0

fo4_ammo_pointer_hook_site:
  jmp fo4_ammo_pointer_hook_mem
  nop 0x1
fo4_ammo_pointer_hook_return:
registersymbol(fo4_ammo_pointer_hook_site)
registersymbol(fo4_ammo_ptr)

[DISABLE]
fo4_ammo_pointer_hook_site:
  db 48 8B D3 49 8B CF
unregistersymbol(fo4_ammo_ptr)
unregistersymbol(fo4_ammo_pointer_hook_site)
dealloc(fo4_ammo_pointer_hook_mem)
