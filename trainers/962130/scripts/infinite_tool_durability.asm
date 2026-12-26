[ENABLE]
aobscanmodule(grd_infinite_tool_durability_scan,Maine-Win64-Shipping.exe,F3 0F 10 ?? ?? ?? 00 00 ?? ?? ?? F3 41 0F 5C C8 0F 2F ?? 73 ?? 0F 57 ?? EB ?? F3 0F 5D)
aobscanregion(grd_infinite_tool_durability_site,grd_infinite_tool_durability_scan+0xB,grd_infinite_tool_durability_scan+0xF,F3 41 0F 5C C8)
assert(grd_infinite_tool_durability_site,F3 41 0F 5C C8)
alloc(grd_infinite_tool_durability_mem,0x1000,grd_infinite_tool_durability_site)
label(grd_infinite_tool_durability_return)

grd_infinite_tool_durability_mem:
  push 0x461c4000
  movss xmm1,dword ptr [rsp]
  add rsp,8
  subss xmm1,xmm8
  jmp grd_infinite_tool_durability_return

grd_infinite_tool_durability_site:
  jmp grd_infinite_tool_durability_mem
grd_infinite_tool_durability_return:

registersymbol(grd_infinite_tool_durability_site)

[DISABLE]
grd_infinite_tool_durability_site:
  db F3 41 0F 5C C8

unregistersymbol(grd_infinite_tool_durability_site)
dealloc(grd_infinite_tool_durability_mem)
