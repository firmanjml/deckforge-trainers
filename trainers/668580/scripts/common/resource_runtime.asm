[ENABLE]
aobscanmodule(ah_resource_hook_site,AtomicHeart-Win64-Shipping.exe,41 83 78 30 00 7E ?? ?? ?? C0 C3)
assert(ah_resource_hook_site,41 83 78 30 00)
alloc(ah_resource_hook_mem,0x1000,ah_resource_hook_site)
label(ah_resource_hook_return)
label(ah_resource_hook_code)
label(ah_resource_hook_skipcode)
label(ah_sp_res_1)
label(ah_res_1)
label(ah_res_2)
label(ah_res_3)
label(ah_res_4)
label(ah_res_5)
label(ah_res_6)
label(ah_res_7)
label(ah_res_8)
label(ah_resource_hook_GetItemType)

ah_resource_hook_mem:
  cmp dword ptr [ah_sp_res_1],0x0
  jne @f
  cmp dword ptr [ah_res_1],0x0
  jne @f
  cmp dword ptr [ah_res_2],0x0
  jne @f
  cmp dword ptr [ah_res_3],0x0
  jne @f
  cmp dword ptr [ah_res_4],0x0
  jne @f
  cmp dword ptr [ah_res_5],0x0
  jne @f
  cmp dword ptr [ah_res_6],0x0
  jne @f
  cmp dword ptr [ah_res_7],0x0
  jne @f
  cmp dword ptr [ah_res_8],0x0
  je ah_resource_hook_skipcode
@@:
  push rax
  push rbx
  push rcx
  push rdx
  mov rcx,[r8+0x28]
  test rcx,rcx
  je ah_resource_hook_code
  movzx eax,byte ptr [rcx+0xF0]
  cmp al,0x1
  je @f
  cmp al,0x9
  jne ah_resource_hook_code
@@:
  mov rcx,[rcx+0x88]
  test rcx,rcx
  je ah_resource_hook_code
  mov edx,[rcx+0x30]
  mov rcx,[rcx+0x28]
  test rcx,rcx
  je ah_resource_hook_code
  call ah_resource_hook_GetItemType
  dec eax
  js ah_resource_hook_code
  cmp eax,#9
  jg ah_resource_hook_code
  lea rdx,[ah_sp_res_1]
  mov edx,[rdx+rax*4]
  cmp edx,0x0
  jle ah_resource_hook_code
  mov [r8+0x30],edx

ah_resource_hook_code:
  pop rdx
  pop rcx
  pop rbx
  pop rax

ah_resource_hook_skipcode:
  cmp dword ptr [r8+0x30],0x0
  jmp ah_resource_hook_return

align 0x10
ah_sp_res_1:
  dd 0

ah_res_1:
  dd 0

ah_res_2:
  dd 0

ah_res_3:
  dd 0

ah_res_4:
  dd 0

ah_res_5:
  dd 0

ah_res_6:
  dd 0

ah_res_7:
  dd 0

ah_res_8:
  dd 0

align 0x10
ah_resource_hook_GetItemType:
  db 83 FA 0D 0F 85 41 00 00 00 48 BB 1D 04 15 04 19 04 20 04 48 39 19 0F 85 2E 00 00 00 48 BB 1E 04 1F 04 1E 04 1B 04 48 39 59 08 0F 85 1A 00 00 00 48 BB 18 04 1C 04 15 04 20 04 48 39 59 10 0F 85 06 00 00 00 B8 01 00 00 00 C3 83 FA 12 0F 85 62 00 00 00 48 BB 14 04 15 04 22 04 10 04 48 39 19 0F 85 4F 00 00 00 48 BB 1B 04 18 04 20 00 18 04 48 39 59 08 0F 85 3B 00 00 00 48 BB 17 04 20 00 1C 04 15 04 48 39 59 10 0F 85 27 00 00 00 48 BB 22 04 10 04 1B 04 1B 04 48 39 59 18 0F 85 13 00 00 00 81 79 20 10 04 00 00 0F 85 06 00 00 00 B8 02 00 00 00 C3 83 FA 17 0F 85 76 00 00 00 48 BB 21 04 18 04 1D 04 22 04 48 39 19 0F 85 63 00 00 00 48 BB 15 04 22 04 18 04 27 04 48 39 59 08 0F 85 4F 00 00 00 48 BB 15 04 21 04 1A 04 18 04 48 39 59 10 0F 85 3B 00 00 00 48 BB 19 04 20 00 1C 04 10 04 48 39 59 18 0F 85 27 00 00 00 48 BB 22 04 15 04 20 04 18 04 48 39 59 20 0F 85 13 00 00 00 81 79 28 10 04 1B 04 0F 85 06 00 00 00 B8 03 00 00 00 C3 83 FA 0D 0F 85 41 00 00 00 48 BB 11 04 18 04 1E 04 1C 04 48 39 19 0F 85 2E 00 00 00 48 BB 10 04 22 04 15 04 20 04 48 39 59 08 0F 85 1A 00 00 00 48 BB 18 04 10 04 1B 04 2B 04 48 39 59 10 0F 85 06 00 00 00 B8 04 00 00 00 C3 83 FA 0F 0F 85 4E 00 00 00 48 BB 21 04 12 04 15 04 20 04 48 39 19 0F 85 3B 00 00 00 48 BB 25 04 1F 04 20 04 1E 04 48 39 59 08 0F 85 27 00 00 00 48 BB 12 04 1E 04 14 04 1D 04 48 39 59 10 0F 85 13 00 00 00 81 79 18 18 04 1A 04 0F 85 06 00 00 00 B8 05 00 00 00 C3 83 FA 06 0F 85 26 00 00 00 48 BB 25 04 18 04 1C 04 18 04 48 39 19 0F 85 13 00 00 00 81 79 08 2F 04 00 00 0F 85 06 00 00 00 B8 06 00 00 00 C3 83 FA 11 0F 85 55 00 00 00 48 BB 1C 04 18 04 1A 04 20 04 48 39 19 0F 85 42 00 00 00 48 BB 1E 04 2D 04 1B 04 15 04 48 39 59 08 0F 85 2E 00 00 00 48 BB 1A 04 22 04 20 04 1E 04 48 39 59 10 0F 85 1A 00 00 00 48 BB 1D 04 18 04 1A 04 10 04 48 39 59 18 0F 85 06 00 00 00 B8 07 00 00 00 C3 83 FA 0D 0F 85 41 00 00 00 48 BB 2D 04 1D 04 15 04 20 04 48 39 19 0F 85 2E 00 00 00 48 BB 13 04 1E 04 1C 04 1E 04 48 39 59 08 0F 85 1A 00 00 00 48 BB 14 04 23 04 1B 04 2C 04 48 39 59 10 0F 85 06 00 00 00 B8 08 00 00 00 C3 83 FA 0C 0F 85 41 00 00 00 48 BB 1D 04 15 04 19 04 20 04 48 39 19 0F 85 2E 00 00 00 48 BB 1E 04 1C 04 1E 04 14 04 48 39 59 08 0F 85 1A 00 00 00 48 BB 23 04 1B 04 2C 04 00 00 48 39 59 10 0F 85 06 00 00 00 B8 09 00 00 00 C3 31 C0 C3 00 00 00 00 00 00 00

ah_resource_hook_site:
  jmp ah_resource_hook_mem
ah_resource_hook_return:
registersymbol(ah_resource_hook_site)
registersymbol(ah_sp_res_1)
registersymbol(ah_res_1)
registersymbol(ah_res_2)
registersymbol(ah_res_3)
registersymbol(ah_res_4)
registersymbol(ah_res_5)
registersymbol(ah_res_6)
registersymbol(ah_res_7)
registersymbol(ah_res_8)

[DISABLE]
ah_resource_hook_site:
  db 41 83 78 30 00
unregistersymbol(ah_res_8)
unregistersymbol(ah_res_7)
unregistersymbol(ah_res_6)
unregistersymbol(ah_res_5)
unregistersymbol(ah_res_4)
unregistersymbol(ah_res_3)
unregistersymbol(ah_res_2)
unregistersymbol(ah_res_1)
unregistersymbol(ah_sp_res_1)
unregistersymbol(ah_resource_hook_site)
dealloc(ah_resource_hook_mem)
