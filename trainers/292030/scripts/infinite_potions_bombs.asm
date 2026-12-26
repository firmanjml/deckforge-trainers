[ENABLE]
aobscanmodule(w3_infinite_potions_bombs_site,witcher3.exe,8B 4C 24 20 89 48 04 48 8B)
assert(w3_infinite_potions_bombs_site,8B 4C 24 20 89 48 04)
alloc(w3_infinite_potions_bombs_mem,0x1000,w3_infinite_potions_bombs_site)
label(w3_infinite_potions_bombs_return)
label(w3_infinite_potions_bombs_code)

w3_infinite_potions_bombs_mem:
  mov ecx,[rsp+0x20]
  cmp [rax+0x4],ecx
  jle w3_infinite_potions_bombs_code
  mov ecx,[rax+0x4]

w3_infinite_potions_bombs_code:
  mov [rax+0x4],ecx
  jmp w3_infinite_potions_bombs_return

w3_infinite_potions_bombs_site:
  jmp w3_infinite_potions_bombs_mem
  nop 0x2
w3_infinite_potions_bombs_return:
registersymbol(w3_infinite_potions_bombs_site)

[DISABLE]
w3_infinite_potions_bombs_site:
  db 8B 4C 24 20 89 48 04
unregistersymbol(w3_infinite_potions_bombs_site)
dealloc(w3_infinite_potions_bombs_mem)
