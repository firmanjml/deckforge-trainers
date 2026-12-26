// No trainer/game executable was run. Legendary takes priority over extraordinary.
// Original helper machine code is retained verbatim, including its gear-name strings.
// Its RIP-relative data references require tables exactly 0x100 bytes before it.

[ENABLE]
aobscanmodule(hl_gear_anchor,HogwartsLegacy.exe,8B DF 39 ?? ?? 7E ?? ?? ?? ?? ?? ?? ?? 48 63 55 50 49 8D 40 14)
aobscanregion(hl_gear_site,hl_gear_anchor+0xD,hl_gear_anchor+0x14,48 63 55 50 49 8D 40 14)
assert(hl_gear_site,48 63 55 50 49 8D 40 14)
alloc(hl_gear_mem,4096,hl_gear_site)
label(hl_gear_return)
label(hl_gear_begin)
label(hl_gear_done)
label(hl_gear_original)
label(hl_gear_clear_legendary)
label(hl_gear_clear_extraordinary)
label(hl_gear_check_extraordinary)
label(hl_gear_set_chance)
label(hl_gear_index_ready)
label(hl_gear_find_gears)
label(hl_gear_legendary_chances)
label(hl_gear_legendary_count)
label(hl_gear_extraordinary_chances)
label(hl_gear_extraordinary_count)
label(hl_gear_random_index)
label(hl_gear_saved_probability)
label(hl_gear_extraordinary)
label(hl_gear_legendary)

hl_gear_mem:
  pushfq
  cmp dword ptr [hl_gear_extraordinary],1
  je hl_gear_begin
  cmp dword ptr [hl_gear_legendary],1
  jne hl_gear_original
hl_gear_begin:
  push rax
  push rbx
  push rcx
  push rdx
  push rsi
  mov [hl_gear_saved_probability],ebx
  mov ebx,[rbp+0x50]
  cmp ebx,0
  jle hl_gear_done
  mov rsi,[rbp+0x48]
  lea rdx,[hl_gear_legendary_chances]
  xor rax,rax
  xor rcx,rcx
hl_gear_clear_legendary:
  mov [rdx+rcx*8],rax
  inc ecx
  cmp ecx,8
  jl hl_gear_clear_legendary
  lea rdx,[hl_gear_extraordinary_chances]
  xor rcx,rcx
hl_gear_clear_extraordinary:
  mov [rdx+rcx*8],rax
  inc ecx
  cmp ecx,8
  jl hl_gear_clear_extraordinary
  xor rdx,rdx
  mov [hl_gear_legendary_count],edx
  mov [hl_gear_extraordinary_count],edx
  mov edx,ebx
  mov rcx,rsi
  call hl_gear_find_gears
  cmp dword ptr [hl_gear_legendary],1
  jne hl_gear_check_extraordinary
  mov esi,[hl_gear_legendary_count]
  cmp esi,0
  jle hl_gear_check_extraordinary
  lea rdx,[hl_gear_legendary_chances]
  jmp hl_gear_set_chance
hl_gear_check_extraordinary:
  cmp dword ptr [hl_gear_extraordinary],1
  jne hl_gear_done
  mov esi,[hl_gear_extraordinary_count]
  cmp esi,0
  jle hl_gear_done
  lea rdx,[hl_gear_extraordinary_chances]
hl_gear_set_chance:
  mov ecx,[hl_gear_random_index]
  cmp ecx,esi
  jl hl_gear_index_ready
  xor ecx,ecx
hl_gear_index_ready:
  mov rax,[rdx+rcx*8]
  test rax,rax
  je hl_gear_done
  mov edx,#999999999
  mov [rax+0x14],edx
  dec edx
  mov [hl_gear_saved_probability],edx
  inc ecx
  mov [hl_gear_random_index],ecx
hl_gear_done:
  pop rsi
  pop rdx
  pop rcx
  pop rbx
  pop rax
  mov ebx,[hl_gear_saved_probability]
hl_gear_original:
  popfq
  movsxd rdx,dword ptr [rbp+0x50]
  lea rax,[r8+0x14]
  jmp hl_gear_return

align 4
hl_gear_extraordinary:
  dd 0
hl_gear_legendary:
  dd 0

// The next 0x100 bytes reproduce the source table/helper relative layout.
align 16
hl_gear_legendary_chances:
  dq 0
  dq 0
  dq 0
  dq 0
  dq 0
  dq 0
  dq 0
  dq 0
hl_gear_legendary_count:
  dd 0
  dd 0
  dd 0
  dd 0
hl_gear_extraordinary_chances:
  dq 0
  dq 0
  dq 0
  dq 0
  dq 0
  dq 0
  dq 0
  dq 0
hl_gear_extraordinary_count:
  dd 0
  dd 0
  dd 0
  dd 0
hl_gear_random_index:
  dd 0
hl_gear_saved_probability:
  dd 0
// 0x58 bytes of padding retain the raw helper's recorded relative references.
  dq 0
  dq 0
  dq 0
  dq 0
  dq 0
  dq 0
  dq 0
  dq 0
  dq 0
  dq 0
  dq 0
hl_gear_find_gears:
  db 50 53 56 57 83 FA 00 0F 8C 80 00 00 00 48 8B D9 31 FF 48 8B 33 48 85 F6 0F 84 35 00 00 00 48 8B CE E8 7A 00 00 00 85 C0 0F 84 25 00 00 00 48 8D 05 1B FF FF FF 8B 0D 55 FF FF FF 83 F9 08 0F 8D 3F 00 00 00 48 89 1C C8 FF 05 42 FF FF FF E9 30 00 00 00 48 8B CE E8 15 01 00 00 85 C0 0F 84 20 00 00 00 48 8D 05 96 FE FF FF 8B 0D D0 FE FF FF 83 F9 08 0F 8D 0A 00 00 00 48 89 1C C8 FF 05 BD FE FF FF 48 8D 5B 20 FF C7 39 D7 7C 85 5F 5E 5B 58 C3 CC CC CC CC CC CC CC CC CC CC CC CC CC CC 53 52 48 8B D9 48 8D 15 7E 02 00 00 E8 8F 01 00 00 84 C0 0F 84 0A 00 00 00 B8 01 00 00 00 E9 A7 00 00 00 48 8D 15 6F 02 00 00 48 8B CB E8 6E 01 00 00 84 C0 0F 84 0A 00 00 00 B8 02 00 00 00 E9 86 00 00 00 48 8D 15 5D 02 00 00 48 8B CB E8 4D 01 00 00 84 C0 0F 84 0A 00 00 00 B8 03 00 00 00 E9 65 00 00 00 48 8D 15 4B 02 00 00 48 8B CB E8 2C 01 00 00 84 C0 0F 84 0A 00 00 00 B8 04 00 00 00 E9 44 00 00 00 48 8D 15 39 02 00 00 48 8B CB E8 0B 01 00 00 84 C0 0F 84 0A 00 00 00 B8 05 00 00 00 E9 23 00 00 00 48 8D 15 29 02 00 00 48 8B CB E8 EA 00 00 00 84 C0 0F 84 0A 00 00 00 B8 06 00 00 00 E9 02 00 00 00 31 C0 5A 5B C3 CC CC CC 53 52 48 8B D9 48 8D 15 34 01 00 00 E8 BF 00 00 00 84 C0 0F 84 0A 00 00 00 B8 01 00 00 00 E9 A7 00 00 00 48 8D 15 2A 01 00 00 48 8B CB E8 9E 00 00 00 84 C0 0F 84 0A 00 00 00 B8 02 00 00 00 E9 86 00 00 00 48 8D 15 1D 01 00 00 48 8B CB E8 7D 00 00 00 84 C0 0F 84 0A 00 00 00 B8 03 00 00 00 E9 65 00 00 00 48 8D 15 10 01 00 00 48 8B CB E8 5C 00 00 00 84 C0 0F 84 0A 00 00 00 B8 04 00 00 00 E9 44 00 00 00 48 8D 15 03 01 00 00 48 8B CB E8 3B 00 00 00 84 C0 0F 84 0A 00 00 00 B8 05 00 00 00 E9 23 00 00 00 48 8D 15 F8 00 00 00 48 8B CB E8 1A 00 00 00 84 C0 0F 84 0A 00 00 00 B8 06 00 00 00 E9 02 00 00 00 31 C0 5A 5B C3 CC CC CC 53 48 8B DA 0F B7 01 85 C0 0F 84 25 00 00 00 3A 03 0F 85 10 00 00 00 48 8B D3 E8 21 00 00 00 3C 01 0F 84 06 00 00 00 48 83 C1 02 EB D7 B8 01 00 00 00 5B C3 31 C0 5B C3 CC CC CC CC CC CC CC CC 0F B6 02 66 39 01 0F 85 18 00 00 00 3C 00 0F 84 0A 00 00 00 48 83 C2 01 48 83 C1 02 EB E2 B8 01 00 00 00 C3 31 C0 C3 CC CC CC CC CC CC CC CC CC 47 65 61 72 5F 48 61 6E 64 5F 4C 65 67 65 6E 64 61 72 79 00 47 65 61 72 5F 48 65 61 64 5F 4C 65 67 65 6E 64 61 72 79 00 47 65 61 72 5F 46 61 63 65 5F 4C 65 67 65 6E 64 61 72 79 00 47 65 61 72 5F 4E 65 63 6B 5F 4C 65 67 65 6E 64 61 72 79 00 47 65 61 72 5F 4F 75 74 66 69 74 5F 4C 65 67 65 6E 64 61 72 79 00 47 65 61 72 5F 42 61 63 6B 5F 4C 65 67 65 6E 64 61 72 79 00 47 65 61 72 5F 48 61 6E 64 5F 45 70 69 63 00 47 65 61 72 5F 48 65 61 64 5F 45 70 69 63 00 47 65 61 72 5F 46 61 63 65 5F 45 70 69 63 00 47 65 61 72 5F 4E 65 63 6B 5F 45 70 69 63 00 47 65 61 72 5F 4F 75 74 66 69 74 5F 45 70 69 63 00 47 65 61 72 5F 42 61 63 6B 5F 45 70 69 63 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00

hl_gear_site:
  jmp hl_gear_mem
  nop 3
hl_gear_return:

registersymbol(hl_gear_site)
registersymbol(hl_gear_extraordinary)
registersymbol(hl_gear_legendary)

[DISABLE]
hl_gear_site:
  db 48 63 55 50 49 8D 40 14
unregistersymbol(hl_gear_legendary)
unregistersymbol(hl_gear_extraordinary)
unregistersymbol(hl_gear_site)
dealloc(hl_gear_mem)

