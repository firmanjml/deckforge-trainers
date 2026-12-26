[ENABLE]
aobscanmodule(fc6_pickup_site,FC_m64d3d12.dll,41 80 7F 3D 00 41 8B 77 38 ?? ?? ?? ?? 0F 84 ?? ?? 00 00)
aobscanmodule(fc6_pickup_ref,FC_m64d3d12.dll,49 8B CD F3 48 0F 2A ?? 0F 28 ?? FF ?? ?? 83 ?? 04 75)
assert(fc6_pickup_site,41 80 7F 3D 00 41 8B 77 38)
alloc(fc6_pickup_mem,0x1000,fc6_pickup_site)
label(fc6_pickup_at_8a)
label(fc6_pickup_at_a5)
label(fc6_pickup_at_c1)
label(fc6_pickup_at_c6)
label(fc6_pickup_at_e1)
label(fc6_pickup_at_fd)
label(fc6_pickup_at_102)
label(fc6_pickup_at_119)
label(fc6_pickup_at_130)
label(fc6_pickup_at_147)
label(fc6_pickup_at_15e)
label(fc6_pickup_at_175)
label(fc6_pickup_at_190)
label(fc6_pickup_at_300)
label(fc6_pickup_at_32a)
label(fc6_pickup_at_396)
label(fc6_pickup_at_39c)
label(fc6_pickup_at_3d5)
label(fc6_pickup_at_42b)
label(fc6_pickup_at_481)
label(fc6_pickup_at_4d7)
label(fc6_pickup_return)
label(fc6_infinite_money)
label(fc6_money_multiplier)
label(fc6_infinite_uranium)
label(fc6_uranium_multiplier)
label(fc6_infinite_materials)
label(fc6_infinite_camp_resources)
label(fc6_pickup_multiplier)
label(fc6_infinite_cash_dlc1)
label(fc6_infinite_respect_dlc2)
label(fc6_infinite_penance_dlc3)

fc6_pickup_mem:
  mov esi,dword ptr [r15+0x38]
  push rax
  push rcx
  push rdx
  lea rax,[fc6_infinite_money]
  mov ecx,dword ptr [rax]
  or ecx,dword ptr [fc6_money_multiplier]
  or ecx,dword ptr [fc6_infinite_uranium]
  or ecx,dword ptr [fc6_uranium_multiplier]
  or ecx,dword ptr [fc6_infinite_materials]
  or ecx,dword ptr [fc6_infinite_camp_resources]
  or ecx,dword ptr [fc6_pickup_multiplier]
  or ecx,dword ptr [fc6_infinite_cash_dlc1]
  or ecx,dword ptr [fc6_infinite_respect_dlc2]
  or ecx,dword ptr [fc6_infinite_penance_dlc3]
  cmp ecx,0
  je fc6_pickup_at_190
  mov rcx,qword ptr [r13+0x10]
  test rcx,rcx
  je fc6_pickup_at_190
  call fc6_pickup_at_300
  cmp eax,1
  je fc6_pickup_at_8a
  cmp eax,2
  je fc6_pickup_at_c6
  cmp eax,3
  je fc6_pickup_at_147
  cmp eax,4
  je fc6_pickup_at_15e
  cmp eax,5
  je fc6_pickup_at_102
  cmp eax,6
  je fc6_pickup_at_119
  cmp eax,7
  je fc6_pickup_at_130
  jmp fc6_pickup_at_190

fc6_pickup_at_8a:
  cmp dword ptr [fc6_money_multiplier],0
  je fc6_pickup_at_a5
  push rsi
  fild dword ptr [rsp]
  fmul dword ptr [fc6_money_multiplier]
  fistp dword ptr [rsp]
  pop rsi

fc6_pickup_at_a5:
  cmp dword ptr [fc6_infinite_money],1
  jne fc6_pickup_at_c1
  mov esi,0xf423f
  mov dword ptr [fc6_infinite_money],0

fc6_pickup_at_c1:
  jmp fc6_pickup_at_190

fc6_pickup_at_c6:
  cmp dword ptr [fc6_uranium_multiplier],0
  je fc6_pickup_at_e1
  push rsi
  fild dword ptr [rsp]
  fmul dword ptr [fc6_uranium_multiplier]
  fistp dword ptr [rsp]
  pop rsi

fc6_pickup_at_e1:
  cmp dword ptr [fc6_infinite_uranium],1
  jne fc6_pickup_at_fd
  mov esi,0xf423f
  mov dword ptr [fc6_infinite_uranium],0

fc6_pickup_at_fd:
  jmp fc6_pickup_at_190

fc6_pickup_at_102:
  cmp dword ptr [fc6_infinite_cash_dlc1],1
  jne fc6_pickup_at_190
  mov esi,0xf423f
  jmp fc6_pickup_at_190

fc6_pickup_at_119:
  cmp dword ptr [fc6_infinite_respect_dlc2],1
  jne fc6_pickup_at_190
  mov esi,0xf423f
  jmp fc6_pickup_at_190

fc6_pickup_at_130:
  cmp dword ptr [fc6_infinite_penance_dlc3],1
  jne fc6_pickup_at_190
  mov esi,0xf423f
  jmp fc6_pickup_at_190

fc6_pickup_at_147:
  cmp dword ptr [fc6_infinite_materials],1
  jne fc6_pickup_at_175
  mov esi,0xf423f
  jmp fc6_pickup_at_190

fc6_pickup_at_15e:
  cmp dword ptr [fc6_infinite_camp_resources],1
  jne fc6_pickup_at_175
  mov esi,0xf423f
  jmp fc6_pickup_at_190

fc6_pickup_at_175:
  cmp dword ptr [fc6_pickup_multiplier],0
  je fc6_pickup_at_190
  push rsi
  fild dword ptr [rsp]
  fmul dword ptr [fc6_pickup_multiplier]
  fistp dword ptr [rsp]
  pop rsi

fc6_pickup_at_190:
  pop rdx
  pop rcx
  pop rax
  cmp byte ptr [r15+0x3d],0
  jmp fc6_pickup_return

fc6_pickup_at_300:
  lea rcx,[rcx+0xc]
  mov rdx,0x6f4d2f79656e6f4d
  cmp qword ptr [rcx],rdx
  jne fc6_pickup_at_32a
  cmp dword ptr [rcx+8],0x79656e
  jne fc6_pickup_at_4d7
  mov eax,1
  ret

fc6_pickup_at_32a:
  mov rdx,0x72432f6172746554
  cmp qword ptr [rcx],rdx
  jne fc6_pickup_at_39c
  mov rdx,0x614d676e69746661
  cmp qword ptr [rcx+8],rdx
  jne fc6_pickup_at_4d7
  mov rdx,0x2f736c6169726574
  cmp qword ptr [rcx+0x10],rdx
  jne fc6_pickup_at_4d7
  lea rcx,[rcx+0x27]
  mov rdx,0x6b6361706b636142
  cmp qword ptr [rcx],rdx
  jne fc6_pickup_at_396
  mov rdx,0x6c6169726574614d
  cmp qword ptr [rcx+8],rdx
  jne fc6_pickup_at_396
  mov eax,2
  ret

fc6_pickup_at_396:
  mov eax,3
  ret

fc6_pickup_at_39c:
  mov rdx,0x6d657449746f6f4c
  cmp qword ptr [rcx],rdx
  jne fc6_pickup_at_3d5
  mov rdx,0x696d6f6e6f63452f
  cmp qword ptr [rcx+8],rdx
  jne fc6_pickup_at_4d7
  cmp word ptr [rcx+0x10],0x2f63
  jne fc6_pickup_at_4d7
  mov eax,4
  ret

fc6_pickup_at_3d5:
  mov rdx,0x442f736d6574495f
  cmp qword ptr [rcx+8],rdx
  jne fc6_pickup_at_42b
  mov rdx,0x2f736161565f434c
  cmp qword ptr [rcx+0x10],rdx
  jne fc6_pickup_at_42b
  mov rdx,0x79636e6572727543
  cmp qword ptr [rcx+0x18],rdx
  jne fc6_pickup_at_42b
  mov rdx,0x6e656d676172462f
  cmp qword ptr [rcx+0x20],rdx
  jne fc6_pickup_at_42b
  mov eax,5
  ret

fc6_pickup_at_42b:
  mov rdx,0x442f736d6574495f
  cmp qword ptr [rcx+8],rdx
  jne fc6_pickup_at_481
  mov rdx,0x6e616761505f434c
  cmp qword ptr [rcx+0x10],rdx
  jne fc6_pickup_at_481
  mov rdx,0x636e65727275432f
  cmp qword ptr [rcx+0x18],rdx
  jne fc6_pickup_at_481
  mov rdx,0x69746172794b2f79
  cmp qword ptr [rcx+0x20],rdx
  jne fc6_pickup_at_481
  mov eax,6
  ret

fc6_pickup_at_481:
  mov rdx,0x442f736d6574495f
  cmp qword ptr [rcx+8],rdx
  jne fc6_pickup_at_4d7
  mov rdx,0x7065736f4a5f434c
  cmp qword ptr [rcx+0x10],rdx
  jne fc6_pickup_at_4d7
  mov rdx,0x6e65727275432f68
  cmp qword ptr [rcx+0x18],rdx
  jne fc6_pickup_at_4d7
  mov rdx,0x736e69532f7963
  cmp qword ptr [rcx+0x20],rdx
  jne fc6_pickup_at_4d7
  mov eax,7
  ret

fc6_pickup_at_4d7:
  xor eax,eax
  ret
  add byte ptr [rax],al
  add byte ptr [rax],al
  add byte ptr [rax],al

align 0x10
fc6_infinite_money:
  dd 0

fc6_money_multiplier:
  dd 0

fc6_infinite_uranium:
  dd 0

fc6_uranium_multiplier:
  dd 0

fc6_infinite_materials:
  dd 0

fc6_infinite_camp_resources:
  dd 0

fc6_pickup_multiplier:
  dd 0

fc6_infinite_cash_dlc1:
  dd 0

fc6_infinite_respect_dlc2:
  dd 0

fc6_infinite_penance_dlc3:
  dd 0

fc6_pickup_site:
  jmp fc6_pickup_mem
  nop 0x4
fc6_pickup_return:

registersymbol(fc6_pickup_site)
registersymbol(fc6_infinite_money)
registersymbol(fc6_money_multiplier)
registersymbol(fc6_infinite_uranium)
registersymbol(fc6_uranium_multiplier)
registersymbol(fc6_infinite_materials)
registersymbol(fc6_infinite_camp_resources)
registersymbol(fc6_pickup_multiplier)
registersymbol(fc6_infinite_cash_dlc1)
registersymbol(fc6_infinite_respect_dlc2)
registersymbol(fc6_infinite_penance_dlc3)

[DISABLE]
fc6_pickup_site:
  db 41 80 7F 3D 00 41 8B 77 38

unregistersymbol(fc6_infinite_penance_dlc3)
unregistersymbol(fc6_infinite_respect_dlc2)
unregistersymbol(fc6_infinite_cash_dlc1)
unregistersymbol(fc6_pickup_multiplier)
unregistersymbol(fc6_infinite_camp_resources)
unregistersymbol(fc6_infinite_materials)
unregistersymbol(fc6_uranium_multiplier)
unregistersymbol(fc6_infinite_uranium)
unregistersymbol(fc6_money_multiplier)
unregistersymbol(fc6_infinite_money)
unregistersymbol(fc6_pickup_site)
dealloc(fc6_pickup_mem)
