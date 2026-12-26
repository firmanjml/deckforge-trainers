[ENABLE]
aobscanmodule(tew_items_site,evilwithin.exe,75 04 41 03 59 10 FF ?? ?? 3B ?? 7C ?? ?? ?? ?? 8B)
assert(tew_items_site,75 04 41 03 59 10)
alloc(tew_items_mem,0x1000,tew_items_site)
label(tew_items_matches)
label(tew_items_parts)
label(tew_items_ammo)
label(tew_items_medical)
label(tew_items_apply)
label(tew_items_code)
label(tew_items_end)
label(tew_items_return)
label(tew_items_saved)
label(tew_infinite_ammo)
label(tew_infinite_matches)
label(tew_infinite_medical)
label(tew_infinite_parts)
label(tew_upgrade_points)

tew_items_mem:
  jne tew_items_end
  push rax
  push rcx
  push rdx
  xor ecx,ecx
  mov rax,[r9+8]
  test rax,rax
  je tew_items_code
  mov rax,[rax+8]
  test rax,rax
  je tew_items_code
  mov rdx,0x2F726579616C702F // "/player/"
  cmp [rax+4],rdx
  jne tew_items_ammo
  mov rdx,0x5F65646172677075 // "upgrade_"
  cmp [rax+0xC],rdx
  jne tew_items_matches
  cmp dword ptr [rax+0x14],0x6D657469 // "item"
  jne tew_items_code
  mov ecx,[tew_upgrade_points]
  jmp tew_items_apply

tew_items_matches:
  mov rdx,0x697473686374616D // "matchsti"
  cmp [rax+0xC],rdx
  jne tew_items_parts
  cmp word ptr [rax+0x14],0x6B63 // "ck"
  jne tew_items_code
  cmp dword ptr [tew_infinite_matches],1
  jne tew_items_code
  mov ecx,[r9+0x18]
  jmp tew_items_apply

tew_items_parts:
  mov rdx,0x7261705F70617274 // "trap_par"
  cmp [rax+0xC],rdx
  jne tew_items_code
  cmp word ptr [rax+0x14],0x7374 // "ts"
  jne tew_items_code
  cmp dword ptr [tew_infinite_parts],1
  jne tew_items_code
  mov ecx,0x3E7
  jmp tew_items_apply

tew_items_ammo:
  cmp dword ptr [rax],0x6F6D6D61 // "ammo"
  jne tew_items_medical
  cmp byte ptr [rax+4],0x2F
  jne tew_items_code
  cmp dword ptr [tew_infinite_ammo],1
  jne tew_items_code
  mov ecx,[r9+0x18]
  jmp tew_items_apply

tew_items_medical:
  mov rdx,0x68746C6165682F79 // "y/health"
  cmp [rax+8],rdx
  jne tew_items_code
  mov rdx,0x696174737269662F // "/firstai"
  cmp [rax+0x10],rdx
  jne tew_items_code
  cmp word ptr [rax+0x18],0x2F64 // "d/"
  jne tew_items_code
  cmp dword ptr [tew_infinite_medical],1
  jne tew_items_code
  mov ecx,[r9+0x18]
  test ecx,ecx
  jns tew_items_apply
  mov ecx,0x63

tew_items_apply:
  test ecx,ecx
  jle tew_items_code
  mov [r9+0x10],ecx

tew_items_code:
  pop rdx
  pop rcx
  pop rax
  add ebx,[r9+0x10]

tew_items_end:
  jmp tew_items_return

tew_items_saved:
  readmem(tew_items_site,6)

align 0x10
tew_infinite_ammo:
  dd 0

tew_infinite_matches:
  dd 0

tew_infinite_medical:
  dd 0

tew_infinite_parts:
  dd 0

tew_upgrade_points:
  dd 0

tew_items_site:
  jmp tew_items_mem
  nop 0x1
tew_items_return:

registersymbol(tew_items_site)
registersymbol(tew_items_saved)
registersymbol(tew_infinite_ammo)
registersymbol(tew_infinite_matches)
registersymbol(tew_infinite_medical)
registersymbol(tew_infinite_parts)
registersymbol(tew_upgrade_points)

[DISABLE]
tew_items_site:
  readmem(tew_items_saved,6)

unregistersymbol(tew_upgrade_points)
unregistersymbol(tew_infinite_parts)
unregistersymbol(tew_infinite_medical)
unregistersymbol(tew_infinite_matches)
unregistersymbol(tew_infinite_ammo)
unregistersymbol(tew_items_saved)
unregistersymbol(tew_items_site)
dealloc(tew_items_mem)
