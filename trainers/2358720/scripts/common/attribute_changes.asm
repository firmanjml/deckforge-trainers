[ENABLE]
aobscanmodule(bmw_attribute_changes_scan,b1-Win64-Shipping.exe,F3 0F 11 45 F4 48 8B 87 ?? ?? 00 00 ?? ?? ?? 0F B6 55 E8 F3 0F 10 45 E0 F2 0F 10 ?? ?? ?? ?? E8)
aobscanregion(bmw_attribute_changes_site,bmw_attribute_changes_scan+0xF,bmw_attribute_changes_scan+0x17,0F B6 55 E8 F3 0F 10 45 E0)
assert(bmw_attribute_changes_site,0F B6 55 E8 F3 0F 10 45 E0)
alloc(bmw_attribute_changes_mem,0x1000,bmw_attribute_changes_site)
label(bmw_changes_turn)
label(bmw_changes_no_update)
label(bmw_changes_stamina)
label(bmw_changes_step)
label(bmw_changes_code)
label(bmw_attribute_changes_return)
label(bmw_attribute_changes_saved)
label(bmw_update_attributes)
label(bmw_update_turn)
label(bmw_stamina_step)

bmw_attribute_changes_mem:
  // [rbp-0x18] = attribute index, [rbp-0x20] = new value
  push rax
  mov rax,[bmw_player_actor]
  cmp [rdi+0x10],rax
  jne bmw_changes_code
  movzx eax,byte ptr [rbp-0x18]
  cmp eax,0x9E // stamina
  jne bmw_changes_code
  movss xmm0,dword ptr [rbp-0x20]
  movss dword ptr [bmw_stamina_change],xmm0

  // One queued update replaces a stamina change; every tenth stays stamina.
  mov eax,[bmw_update_turn]
  inc eax
  cmp eax,0xA
  jb bmw_changes_turn
  xor eax,eax

bmw_changes_turn:
  mov [bmw_update_turn],eax
  cmp eax,0x9
  je bmw_changes_stamina
  push rcx
  mov rdx,bmw_attribute_updates
  mov ecx,[rdx+rax*4]
  test ecx,ecx
  js bmw_changes_no_update
  mov dword ptr [rdx+rax*4],0xFFFFFFFF
  mov [rbp-0x20],ecx
  mov rdx,bmw_update_attributes
  mov edx,[rdx+rax*4]
  mov byte ptr [rbp-0x18],dl
  pop rcx
  jmp bmw_changes_code

bmw_changes_no_update:
  pop rcx

bmw_changes_stamina:
  cmp dword ptr [bmw_infinite_stamina],1
  jne bmw_changes_step
  movss xmm0,dword ptr [bmw_stamina_limit]

bmw_changes_step:
  addss xmm0,dword ptr [bmw_stamina_step]
  movss dword ptr [rbp-0x20],xmm0

bmw_changes_code:
  pop rax
  readmem(bmw_attribute_changes_site,9)
  jmp bmw_attribute_changes_return

bmw_attribute_changes_saved:
  readmem(bmw_attribute_changes_site,9)

align 0x10
bmw_update_attributes:
  dd 0xC7,0xC6,0x65,0x66,0x6C,0x84,0x85,0x86,0x87

bmw_update_turn:
  dd 0

bmw_stamina_step:
  dd 0x3C23D70A

bmw_attribute_changes_site:
  jmp bmw_attribute_changes_mem
  nop 0x4
bmw_attribute_changes_return:

registersymbol(bmw_attribute_changes_site)
registersymbol(bmw_attribute_changes_saved)

[DISABLE]
bmw_attribute_changes_site:
  readmem(bmw_attribute_changes_saved,9)

unregistersymbol(bmw_attribute_changes_saved)
unregistersymbol(bmw_attribute_changes_site)
dealloc(bmw_attribute_changes_mem)
