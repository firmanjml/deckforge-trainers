[ENABLE]
aobscanmodule(bl2_tokens_site,Borderlands2.exe,29 07 8B 3F 8B 4D 0C 89 39 5F 5E 8B ?? 5D C2 08 00 CC CC CC CC CC CC CC CC CC CC CC CC)
assert(bl2_tokens_site,29 07 8B 3F 8B 4D 0C)
alloc(bl2_tokens_mem,0x1000,bl2_tokens_site)
label(bl2_infinite_badass_tokens_end)
label(bl2_infinite_badass_tokens_skip)
label(bl2_freeze_points_end)
label(bl2_freeze_points_skip)
label(bl2_tokens_return)
label(bl2_infinite_badass_tokens)
label(bl2_freeze_points)

bl2_tokens_mem:
  cmp dword ptr [bl2_infinite_badass_tokens],1
  jne bl2_infinite_badass_tokens_skip
  cmp dword ptr [edi],0
  jle bl2_infinite_badass_tokens_end
  cmp edi,0x4000000
  jle bl2_infinite_badass_tokens_end
  cmp dword ptr [edi],0x3e7
  jge bl2_infinite_badass_tokens_end
  mov dword ptr [edi],0x64

bl2_infinite_badass_tokens_end:

bl2_infinite_badass_tokens_skip:
  cmp dword ptr [bl2_freeze_points],1
  jne bl2_freeze_points_skip
  cmp dword ptr [edi],0
  jle bl2_freeze_points_end
  cmp edi,0x4000000
  jle bl2_freeze_points_end
  cmp dword ptr [edi],0x3e7
  jge bl2_freeze_points_end
  add dword ptr [edi],eax

bl2_freeze_points_end:

bl2_freeze_points_skip:
  sub dword ptr [edi],eax
  mov edi,dword ptr [edi]
  mov ecx,dword ptr [ebp+0xc]
  jmp bl2_tokens_return

align 0x10
bl2_infinite_badass_tokens:
  dd 0

bl2_freeze_points:
  dd 0

bl2_tokens_site:
  jmp bl2_tokens_mem
  nop 0x2
bl2_tokens_return:

registersymbol(bl2_tokens_site)
registersymbol(bl2_infinite_badass_tokens)
registersymbol(bl2_freeze_points)

[DISABLE]
bl2_tokens_site:
  db 29 07 8B 3F 8B 4D 0C

unregistersymbol(bl2_freeze_points)
unregistersymbol(bl2_infinite_badass_tokens)
unregistersymbol(bl2_tokens_site)
dealloc(bl2_tokens_mem)
