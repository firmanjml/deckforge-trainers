[ENABLE]
aobscanmodule(bl3_golden_keys_scan,Borderlands3.exe,33 C0 C3 48 85 C0 74 ?? 8B 40 08 C3)
aobscanregion(bl3_golden_keys_site,bl3_golden_keys_scan+0x6,bl3_golden_keys_scan+0xA,74 F8 8B 40 08)
assert(bl3_golden_keys_site,74 F8 8B 40 08)
alloc(bl3_golden_keys_mem,0x1000,bl3_golden_keys_site)
label(bl3_golden_keys_at_24)
label(bl3_golden_keys_at_27)
label(bl3_golden_keys_return)
label(bl3_golden_keys)

bl3_golden_keys_mem:
  je bl3_golden_keys_at_24
  push rbx
  mov rbx,bl3_golden_key_id
  mov rbx,qword ptr [rbx]
  cmp qword ptr [rax],rbx
  jne bl3_golden_keys_at_27
  mov ebx,dword ptr [bl3_golden_keys]
  test ebx,ebx
  je bl3_golden_keys_at_27
  mov dword ptr [rax+8],ebx
  jmp bl3_golden_keys_at_27

bl3_golden_keys_at_24:
  xor eax,eax
  ret

bl3_golden_keys_at_27:
  pop rbx
  mov eax,dword ptr [rax+8]
  jmp bl3_golden_keys_return

align 0x10
bl3_golden_keys:
  dd 0

bl3_golden_keys_site:
  jmp bl3_golden_keys_mem
bl3_golden_keys_return:

registersymbol(bl3_golden_keys_site)
registersymbol(bl3_golden_keys)

[DISABLE]
bl3_golden_keys_site:
  db 74 F8 8B 40 08

unregistersymbol(bl3_golden_keys)
unregistersymbol(bl3_golden_keys_site)
dealloc(bl3_golden_keys_mem)
