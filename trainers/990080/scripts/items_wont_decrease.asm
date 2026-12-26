// Only the source's consumable/resource item categories suppress negative changes.

[ENABLE]
aobscanmodule(hl_items_site,HogwartsLegacy.exe,44 89 4C 24 20 48 89 4C 24 08 55 53 56 57 41 54 41 55 41 57 ?? 8D ?? 24 ?? ?? FF FF ?? 81 ?? ?? ?? 00 00)
assert(hl_items_site,44 89 4C 24 20)
alloc(hl_items_mem,1024,hl_items_site)
label(hl_items_original)
label(hl_items_zero)
label(hl_items_done)
label(hl_items_return)

hl_items_mem:
  pushfq
  push rax
  cmp r9d,0
  jge hl_items_done
  // Two saved stack slots move the original fifth argument from +28 to +38.
  movzx eax,byte ptr [rsp+0x38]
  cmp al,#1
  je hl_items_zero
  cmp al,#2
  je hl_items_zero
  cmp al,#3
  je hl_items_zero
  cmp al,#6
  je hl_items_zero
  cmp al,#7
  je hl_items_zero
  cmp al,#8
  je hl_items_zero
  cmp al,#16
  je hl_items_zero
  cmp al,#17
  je hl_items_zero
  cmp al,#18
  je hl_items_zero
  cmp al,#19
  je hl_items_zero
  cmp al,#20
  je hl_items_zero
  cmp al,#21
  je hl_items_zero
  cmp al,#22
  je hl_items_zero
  cmp al,#23
  jne hl_items_done
hl_items_zero:
  xor r9d,r9d
hl_items_done:
  pop rax
  popfq
hl_items_original:
  mov [rsp+0x20],r9d
  jmp hl_items_return

hl_items_site:
  jmp hl_items_mem
hl_items_return:
registersymbol(hl_items_site)

[DISABLE]
hl_items_site:
  db 44 89 4C 24 20
unregistersymbol(hl_items_site)
dealloc(hl_items_mem)
