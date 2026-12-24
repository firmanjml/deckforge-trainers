[ENABLE]
aobscanmodule(acm_ammo_aobitemdec,ACMirage.exe,44 2B C0 44 89 03 75 ?? ?? ?? ?? 48 8D ?? 0C E8 ?? ?? ?? ?? 48 8B ?? ?? 48 85 ?? 74)
assert(acm_ammo_aobitemdec,44 2B C0 44 89 03)
alloc(acm_ammo_newmem,$1000,acm_ammo_aobitemdec)
label(acm_ammo_code)
label(acm_ammo_return)
label(acm_ammo_on)
registersymbol(acm_ammo_on)
label(acm_item_decrement)
registersymbol(acm_item_decrement)

acm_ammo_newmem:
  cmp dword ptr [acm_item_decrement],1
  jne acm_ammo_code
  mov dword ptr [acm_item_decrement],0
  cmp dword ptr [acm_ammo_on],1
  jne acm_ammo_code
  cmp eax,0
  jle acm_ammo_code
  cmp r8d,eax
  jle acm_ammo_code
  xor eax,eax
acm_ammo_code:
  sub r8d,eax
  mov [rbx],r8d
  jmp acm_ammo_return


acm_ammo_on:
dd 0


acm_item_decrement:
dd 0

acm_ammo_aobitemdec:
  jmp acm_ammo_newmem
  nop
acm_ammo_return:
registersymbol(acm_ammo_aobitemdec)

aobscanmodule(acm_ammo_type_aobitemtypedec,ACMirage.exe,41 B1 01 8B D6 C6 ?? 24 ?? 00 E8 ?? ?? ?? ?? 8B ?? 24)
assert(acm_ammo_type_aobitemtypedec,41 B1 01 8B D6)
alloc(acm_ammo_type_newmem,$1000,acm_ammo_type_aobitemtypedec)
label(acm_ammo_type_code)
label(acm_ammo_type_return)

acm_ammo_type_newmem:
  cmp esi,1
  jne acm_ammo_type_code
  mov rdx,acm_item_decrement
  mov dword ptr [rdx],1
acm_ammo_type_code:
  mov r9b,01
  mov edx,esi
  jmp acm_ammo_type_return

acm_ammo_type_aobitemtypedec:
  jmp acm_ammo_type_newmem
acm_ammo_type_return:
registersymbol(acm_ammo_type_aobitemtypedec)

[DISABLE]
acm_ammo_type_aobitemtypedec:
  db 41 B1 01 8B D6
unregistersymbol(acm_ammo_type_aobitemtypedec)
dealloc(acm_ammo_type_newmem)

acm_ammo_aobitemdec:
  db 44 2B C0 44 89 03
unregistersymbol(acm_ammo_on)
unregistersymbol(acm_item_decrement)
unregistersymbol(acm_ammo_aobitemdec)
dealloc(acm_ammo_newmem)
