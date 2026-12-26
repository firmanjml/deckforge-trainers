[ENABLE]
aobscanmodule(gow_meters_site,GoW.exe,F3 0F 10 7B 20 45 ?? ?? E8)
assert(gow_meters_site,F3 0F 10 7B 20)
alloc(gow_meters_mem,0x1000,gow_meters_site)
label(gow_meters_arrows)
label(gow_meters_code)
label(gow_meters_return)
label(gow_meters_saved)
label(gow_infinite_rage)
label(gow_infinite_arrows)

gow_meters_mem:
  push rax
  push rcx
  mov rcx,[rbx+0x18]
  test rcx,rcx
  je gow_meters_code
  mov rcx,[rcx]
  mov rax,0x10DBF22D67C1449 // rage meter
  cmp rcx,rax
  jne gow_meters_arrows
  cmp dword ptr [gow_infinite_rage],1
  jne gow_meters_code
  mov dword ptr [rbx+0x20],0x461C4000 // 10000.0
  jmp gow_meters_code

gow_meters_arrows:
  mov rax,0x6871AEE8865BE09E // arrow meter
  cmp rcx,rax
  jne gow_meters_code
  cmp dword ptr [gow_infinite_arrows],1
  jne gow_meters_code
  mov dword ptr [rbx+0x20],0x44778000 // 990.0

gow_meters_code:
  pop rcx
  pop rax
  readmem(gow_meters_site,5)
  jmp gow_meters_return

gow_meters_saved:
  readmem(gow_meters_site,5)

align 0x10
gow_infinite_rage:
  dd 0

gow_infinite_arrows:
  dd 0

gow_meters_site:
  jmp gow_meters_mem
gow_meters_return:

registersymbol(gow_meters_site)
registersymbol(gow_meters_saved)
registersymbol(gow_infinite_rage)
registersymbol(gow_infinite_arrows)

[DISABLE]
gow_meters_site:
  readmem(gow_meters_saved,5)

unregistersymbol(gow_infinite_arrows)
unregistersymbol(gow_infinite_rage)
unregistersymbol(gow_meters_saved)
unregistersymbol(gow_meters_site)
dealloc(gow_meters_mem)
