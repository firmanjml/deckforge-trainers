[ENABLE]
aobscanmodule(lom_item_storage_site,Legend of Mana.exe,49 81 C7 ?? ?? 00 00 89 ?? 24 ?? ?? ?? ?? 8D ?? FF)
assert(lom_item_storage_site,49 81 C7 ?? ?? 00 00)
alloc(lom_item_storage_mem,0x1000,lom_item_storage_site)
label(lom_item_storage_loop)
label(lom_item_storage_code)
label(lom_item_storage_return)
label(lom_item_storage_saved)
label(lom_item_ids)
label(lom_item_amount)

lom_item_storage_mem:
  readmem(lom_item_storage_site,7)
  cmp dword ptr [lom_item_amount],0
  jle lom_item_storage_code
  push rax
  push rcx
  push rdx
  push rsi
  mov edx,[lom_item_amount]
  mov dword ptr [lom_item_amount],0
  mov rsi,lom_item_ids
  xor ecx,ecx

lom_item_storage_loop:
  movzx eax,byte ptr [rsi+rcx]
  mov [r15+rax],dl
  inc ecx
  cmp ecx,0xB9
  jb lom_item_storage_loop
  pop rsi
  pop rdx
  pop rcx
  pop rax

lom_item_storage_code:
  jmp lom_item_storage_return

lom_item_storage_saved:
  readmem(lom_item_storage_site,7)

align 0x10
lom_item_ids:
  db 00 01 02 03 04 05 06 07 08 09 0A 10 11 12 13 14
  db 15 16 17 18 19 1A 1B 1C 1D 1E 1F 20 21 22 23 24
  db 25 26 27 28 29 2A 2B 2C 2D 2E 2F 30 31 32 33 34
  db 35 36 37 38 3D 3E 3F 40 41 42 43 44 45 46 47 48
  db 49 4A 4B 4C 4D 4E 4F 50 51 52 53 54 55 56 57 58
  db 59 5A 5B 5C 5D 5E 5F 60 61 62 63 64 65 66 67 68
  db 69 6A 6B 6C 6D 6E 6F 70 71 72 73 74 75 76 77 78
  db 79 7A 7B 7C 7D 7E 7F 80 81 82 83 84 85 86 87 88
  db 89 8A 8B 8C 8D 8E 8F 90 91 92 93 94 95 96 A0 A1
  db A2 A3 A4 A5 A6 A7 A8 A9 AA AB AC AD B0 B1 B2 B3
  db B4 C0 C1 C2 C3 C4 D0 D1 D2 D8 D9 E0 E1 E2 E3 E4
  db E5 E6 F0 F1 F2 F3 F4 FC FD

lom_item_amount:
  dd 0

lom_item_storage_site:
  jmp lom_item_storage_mem
  nop 0x2
lom_item_storage_return:

registersymbol(lom_item_storage_site)
registersymbol(lom_item_storage_saved)
registersymbol(lom_item_amount)

[DISABLE]
lom_item_storage_site:
  readmem(lom_item_storage_saved,7)

unregistersymbol(lom_item_amount)
unregistersymbol(lom_item_storage_saved)
unregistersymbol(lom_item_storage_site)
dealloc(lom_item_storage_mem)
