[ENABLE]
aobscanmodule(dl1_infinite_cash_scan,gamedll_x64_rwdi.dll,E8 ?? ?? ?? ?? 8B CF 48 85 C0 74 ?? 8B 48 40)
aobscanregion(dl1_infinite_cash_site,dl1_infinite_cash_scan+0x5,dl1_infinite_cash_scan+0x9,8B CF 48 85 C0)
assert(dl1_infinite_cash_site,8B CF 48 85 C0)
alloc(dl1_infinite_cash_mem,0x1000,dl1_infinite_cash_site)
label(dl1_infinite_cash_return)

dl1_infinite_cash_mem:
  mov ecx,edi
  test rax,rax
  je @f
  mov dword ptr [rax+0x40],#99999999
@@:
  test rax,rax
  jmp dl1_infinite_cash_return

dl1_infinite_cash_site:
  jmp dl1_infinite_cash_mem
dl1_infinite_cash_return:

registersymbol(dl1_infinite_cash_site)

[DISABLE]
dl1_infinite_cash_site:
  db 8B CF 48 85 C0

unregistersymbol(dl1_infinite_cash_site)
dealloc(dl1_infinite_cash_mem)
