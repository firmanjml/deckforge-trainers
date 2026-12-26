[ENABLE]
aobscanmodule(doom_points_site,DOOMEternalx64vk.exe,48 63 C2 8B 84 81 ?? ?? ?? 00 C3)
assert(doom_points_site,48 63 C2 8B 84 81 ?? ?? ?? 00)
alloc(doom_points_mem,0x1000,doom_points_site)
label(doom_points_at_1d)
label(doom_points_at_2e)
label(doom_points_at_3f)
label(doom_points_at_4e)
label(doom_points_at_50)
label(doom_points_return)
label(doom_points_saved)
label(doom_weapon_points)
label(doom_mastery_tokens)
label(doom_praetor_points)
label(doom_sentinel_batteries)

doom_points_mem:
  push rbx
  movsxd rax,edx
  db 48 8D 84 81 // lea rax, [rcx + rax*4] <s1>
  readmem(doom_points_site+0x6,3)
  db 00
  cmp edx,0
  jne doom_points_at_1d
  mov ebx,dword ptr [doom_weapon_points]
  test ebx,ebx
  js doom_points_at_50
  jmp doom_points_at_4e

doom_points_at_1d:
  cmp edx,1
  jne doom_points_at_2e
  mov ebx,dword ptr [doom_praetor_points]
  test ebx,ebx
  js doom_points_at_50
  jmp doom_points_at_4e

doom_points_at_2e:
  cmp edx,2
  jne doom_points_at_3f
  mov ebx,dword ptr [doom_mastery_tokens]
  test ebx,ebx
  js doom_points_at_50
  jmp doom_points_at_4e

doom_points_at_3f:
  cmp edx,4
  jne doom_points_at_50
  mov ebx,dword ptr [doom_sentinel_batteries]
  test ebx,ebx
  js doom_points_at_50

doom_points_at_4e:
  mov dword ptr [rax],ebx

doom_points_at_50:
  mov eax,dword ptr [rax]
  pop rbx
  jmp doom_points_return

doom_points_saved:
  readmem(doom_points_site,10)

align 0x10
doom_weapon_points:
  dd 0xFFFFFFFF

doom_mastery_tokens:
  dd 0xFFFFFFFF

doom_praetor_points:
  dd 0xFFFFFFFF

doom_sentinel_batteries:
  dd 0xFFFFFFFF

doom_points_site:
  jmp doom_points_mem
  nop 0x5
doom_points_return:

registersymbol(doom_points_site)
registersymbol(doom_points_saved)
registersymbol(doom_weapon_points)
registersymbol(doom_mastery_tokens)
registersymbol(doom_praetor_points)
registersymbol(doom_sentinel_batteries)

[DISABLE]
doom_points_site:
  readmem(doom_points_saved,10)

unregistersymbol(doom_sentinel_batteries)
unregistersymbol(doom_praetor_points)
unregistersymbol(doom_mastery_tokens)
unregistersymbol(doom_weapon_points)
unregistersymbol(doom_points_saved)
unregistersymbol(doom_points_site)
dealloc(doom_points_mem)
