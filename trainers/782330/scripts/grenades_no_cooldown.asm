[ENABLE]
aobscanmodule(doom_grenades_no_cooldown_site,DOOMEternalx64vk.exe,48 8B 43 F0 48 85 C0 7E ?? 48 3B ?? ?? ?? ?? 00 00)
assert(doom_grenades_no_cooldown_site,48 8B 43 F0 48 85 C0)
alloc(doom_grenades_no_cooldown_mem,0x1000,doom_grenades_no_cooldown_site)
label(doom_grenades_no_cooldown_at_17)
label(doom_grenades_no_cooldown_return)

doom_grenades_no_cooldown_mem:
  mov rax,qword ptr [rbx-0x10]
  test rax,rax
  jle doom_grenades_no_cooldown_at_17
  mov rax,1
  mov qword ptr [rbx-0x10],rax

doom_grenades_no_cooldown_at_17:
  test rax,rax
  jmp doom_grenades_no_cooldown_return

doom_grenades_no_cooldown_site:
  jmp doom_grenades_no_cooldown_mem
  nop 0x2
doom_grenades_no_cooldown_return:

registersymbol(doom_grenades_no_cooldown_site)

[DISABLE]
doom_grenades_no_cooldown_site:
  db 48 8B 43 F0 48 85 C0

unregistersymbol(doom_grenades_no_cooldown_site)
dealloc(doom_grenades_no_cooldown_mem)
