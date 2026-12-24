[ENABLE]
aobscanmodule(acm_inventory_aobitems,ACMirage.exe,74 04 8B 38 EB 02 33 FF 48 8D ?? ?? 40 ?? ?? 74 ?? E8 ?? ?? ?? ?? EB ?? E8 ?? ?? ?? ?? 48 8B)
assert(acm_inventory_aobitems,74 04 8B 38 EB 02 33 FF)
alloc(acm_inventory_newmem,$1000,acm_inventory_aobitems)
label(acm_inventory_code)
label(acm_inventory_return)
label(acm_item_type)
registersymbol(acm_item_type)
label(acm_resources)
label(acm_materials)
registersymbol(acm_resources)
registersymbol(acm_materials)

acm_inventory_newmem:
  je acm_inventory_skip
  mov edi,[acm_item_type]
  cmp edi,1
  je acm_inventory_check_resources
  cmp edi,2
  je acm_inventory_check_materials
  jmp acm_inventory_originalcode

acm_inventory_check_resources:
  mov edi,[acm_resources]
  jmp acm_inventory_setvalue

acm_inventory_check_materials:
  mov edi,[acm_materials]

acm_inventory_setvalue:
  cmp edi,0
  jle acm_inventory_originalcode
  mov [rax],edi

acm_inventory_originalcode:
  mov edi,[rax]
  jmp acm_inventory_code

acm_inventory_skip:
  xor edi,edi

acm_inventory_code:
  jmp acm_inventory_return


acm_resources:
dd 0
acm_materials:
dd 0


acm_item_type:
dd 0


acm_inventory_aobitems:
  jmp acm_inventory_newmem
  nop 3
acm_inventory_return:
registersymbol(acm_inventory_aobitems)

aobscanmodule(acm_inventory_type1_aobitemtype_1,ACMirage.exe,41 8B 96 D8 01 00 00 ?? 8D ?? ?? 89)
assert(acm_inventory_type1_aobitemtype_1,41 8B 96 D8 01 00 00)
alloc(acm_inventory_type1_newmem,$1000,acm_inventory_type1_aobitemtype_1)
label(acm_inventory_type1_code)
label(acm_inventory_type1_return)

acm_inventory_type1_newmem:
  mov rdx,acm_item_type
  mov dword ptr [rdx],1
acm_inventory_type1_code:
  mov edx,[r14+000001D8]
  jmp acm_inventory_type1_return

acm_inventory_type1_aobitemtype_1:
  jmp acm_inventory_type1_newmem
  nop 2
acm_inventory_type1_return:
registersymbol(acm_inventory_type1_aobitemtype_1)

aobscanregion(acm_inventory_type2_aobitemtype_2,acm_inventory_type1_aobitemtype_1,acm_inventory_type1_aobitemtype_1+100,41 8B 86 F0 01 00 00)
assert(acm_inventory_type2_aobitemtype_2,41 8B 86 F0 01 00 00)
alloc(acm_inventory_type2_newmem,$1000,acm_inventory_type2_aobitemtype_2)
label(acm_inventory_type2_code)
label(acm_inventory_type2_return)

acm_inventory_type2_newmem:
  mov rax,acm_item_type
  mov dword ptr [rax],2
acm_inventory_type2_code:
  mov eax,[r14+000001F0]
  jmp acm_inventory_type2_return

acm_inventory_type2_aobitemtype_2:
  jmp acm_inventory_type2_newmem
  nop 2
acm_inventory_type2_return:
registersymbol(acm_inventory_type2_aobitemtype_2)

aobscanregion(acm_inventory_reset_aobitemtype_done,acm_inventory_type1_aobitemtype_1,acm_inventory_type1_aobitemtype_1+100,49 8D 97 74 01 00 00 ?? 8D)
assert(acm_inventory_reset_aobitemtype_done,49 8D 97 74 01 00 00)
alloc(acm_inventory_reset_newmem,$1000,acm_inventory_reset_aobitemtype_done)
label(acm_inventory_reset_code)
label(acm_inventory_reset_return)

acm_inventory_reset_newmem:
  mov rdx,acm_item_type
  mov dword ptr [rdx],0
acm_inventory_reset_code:
  lea rdx,[r15+00000174]
  jmp acm_inventory_reset_return

acm_inventory_reset_aobitemtype_done:
  jmp acm_inventory_reset_newmem
  nop 2
acm_inventory_reset_return:
registersymbol(acm_inventory_reset_aobitemtype_done)

[DISABLE]
acm_inventory_reset_aobitemtype_done:
  db 49 8D 97 74 01 00 00
unregistersymbol(acm_inventory_reset_aobitemtype_done)
dealloc(acm_inventory_reset_newmem)

acm_inventory_type2_aobitemtype_2:
  db 41 8B 86 F0 01 00 00
unregistersymbol(acm_inventory_type2_aobitemtype_2)
dealloc(acm_inventory_type2_newmem)

acm_inventory_type1_aobitemtype_1:
  db 41 8B 96 D8 01 00 00
unregistersymbol(acm_inventory_type1_aobitemtype_1)
dealloc(acm_inventory_type1_newmem)

acm_inventory_aobitems:
  db 74 04 8B 38 EB 02 33 FF
unregistersymbol(acm_item_type)
unregistersymbol(acm_resources)
unregistersymbol(acm_materials)
unregistersymbol(acm_inventory_aobitems)
dealloc(acm_inventory_newmem)
