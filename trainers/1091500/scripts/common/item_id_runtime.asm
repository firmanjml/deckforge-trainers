[ENABLE]
aobscanmodule(cp_item_id_scan,Cyberpunk2077.exe,49 8B 86 ?? ?? 00 00 ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? 3B ?? 74 ?? ?? ?? ?? ?? ?? ?? ?? ?? 48 8B D3 FF D0)
aobscanregion(cp_item_id_site,cp_item_id_scan+0x21,cp_item_id_scan+0x25,48 8B D3 FF D0)
assert(cp_item_id_site,48 8B D3 FF D0)
alloc(cp_item_id_mem,0x1000,cp_item_id_site)
label(cp_item_id_return)
label(cp_item_id_checkquickhackcomponents)
label(cp_item_id_code)
label(cp_money)
label(cp_components)
label(cp_quickhackcomponents)
label(cp_item_id_componentids)
label(cp_item_id_quickcomponentids)

cp_item_id_mem:
  push rax
  push rcx
  test rbx,rbx
  je cp_item_id_code
  mov rdx,cp_playerinventory
  cmp [rdx],r14
  jne cp_item_id_code
  mov rcx,[rbx]
  mov eax,[rcx+0x40]
  cmp eax,0xF5E188EC
  jne @f
  mov edx,[cp_money]
  test edx,edx
  je @f
  mov [rcx+0x78],edx
  mov dword ptr [cp_money],0x0
  jmp cp_item_id_code
@@:
  cmp dword ptr [cp_components],0x1
  jne cp_item_id_checkquickhackcomponents
  lea rdx,[cp_item_id_componentids]
@@:
  cmp [rdx],eax
  je @f
  lea rdx,[rdx+0x4]
  cmp dword ptr [rdx],0x0
  jne @b
  jmp cp_item_id_checkquickhackcomponents
@@:
  mov dword ptr [rcx+0x78],#9999
  jmp cp_item_id_code

cp_item_id_checkquickhackcomponents:
  cmp dword ptr [cp_quickhackcomponents],0x1
  jne cp_item_id_code
  lea rdx,[cp_item_id_quickcomponentids]
@@:
  cmp [rdx],eax
  je @f
  lea rdx,[rdx+0x4]
  cmp dword ptr [rdx],0x0
  jne @b
  jmp cp_item_id_code
@@:
  mov dword ptr [rcx+0x78],#9999

cp_item_id_code:
  pop rcx
  pop rax
  mov rdx,rbx
  call rax
  jmp cp_item_id_return

align 0x10
cp_money:
  dd 0

cp_components:
  dd 0

cp_quickhackcomponents:
  dd 0

align 0x10
cp_item_id_componentids:
  dd 0x5AC5B1CB 0x09E636CA 0x0181345A 0x988865E0 0xDF810683 0x46885739 0xA5EC1EA5 0x3CE54F1F
  dd 0

cp_item_id_quickcomponentids:
  dd 0x62D7084F 0x6B7F4DC8 0xB57F7F11 0x38555834
  dd 0

cp_item_id_site:
  jmp cp_item_id_mem
cp_item_id_return:
registersymbol(cp_item_id_site)
registersymbol(cp_money)
registersymbol(cp_components)
registersymbol(cp_quickhackcomponents)

[DISABLE]
cp_item_id_site:
  db 48 8B D3 FF D0
unregistersymbol(cp_quickhackcomponents)
unregistersymbol(cp_components)
unregistersymbol(cp_money)
unregistersymbol(cp_item_id_site)
dealloc(cp_item_id_mem)
