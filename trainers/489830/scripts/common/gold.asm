[ENABLE]
aobscanmodule(tes_gold_site,SkyrimSE.exe,8B 49 10 03 08 03 F9 EB)
assert(tes_gold_site,8B 49 10 03 08)
alloc(tes_gold_mem,0x1000,tes_gold_site)
label(tes_gold_code)
label(tes_gold_return)
label(tes_gold_saved)
label(tes_gold_amount)

tes_gold_mem:
  push rdx
  mov edx,[tes_gold_amount]
  test edx,edx
  jle tes_gold_code
  mov [rax],edx
  mov dword ptr [rcx+0x10],0

tes_gold_code:
  pop rdx
  mov ecx,[rcx+0x10]
  add ecx,[rax]
  jmp tes_gold_return

tes_gold_saved:
  readmem(tes_gold_site,5)

align 0x10
tes_gold_amount:
  dd 0

tes_gold_site:
  jmp tes_gold_mem
tes_gold_return:

registersymbol(tes_gold_site)
registersymbol(tes_gold_saved)
registersymbol(tes_gold_amount)

[DISABLE]
tes_gold_site:
  readmem(tes_gold_saved,5)

unregistersymbol(tes_gold_amount)
unregistersymbol(tes_gold_saved)
unregistersymbol(tes_gold_site)
dealloc(tes_gold_mem)
