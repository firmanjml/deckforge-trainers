[ENABLE]
aobscanmodule(hl_talent_scan,HogwartsLegacy.exe,FF 15 ?? ?? ?? ?? 8B D8 48 8B 4D F0 48 85 C9 74 ?? E8)
aobscanregion(hl_talent_site,hl_talent_scan+8,hl_talent_scan+0xE,48 8B 4D F0 48 85 C9)
assert(hl_talent_site,48 8B 4D F0 48 85 C9)
alloc(hl_talent_mem,1024,hl_talent_site)
label(hl_talent_original)
label(hl_talent_apply)
label(hl_talent_return)
label(hl_talent_points)

hl_talent_mem:
  mov ecx,[hl_talent_points]
  cmp ecx,0
  jle hl_talent_original
  cmp ecx,#99
  jle hl_talent_apply
  mov ecx,#99
hl_talent_apply:
  mov ebx,ecx
hl_talent_original:
  mov rcx,[rbp-0x10]
  test rcx,rcx
  jmp hl_talent_return

align 4
hl_talent_points:
  dd 0

hl_talent_site:
  jmp hl_talent_mem
  nop 2
hl_talent_return:
registersymbol(hl_talent_site)
registersymbol(hl_talent_points)

[DISABLE]
hl_talent_site:
  db 48 8B 4D F0 48 85 C9
unregistersymbol(hl_talent_points)
unregistersymbol(hl_talent_site)
dealloc(hl_talent_mem)
