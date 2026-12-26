[ENABLE]
alloc(bmw_skill_cooldown_mem,0x1000,bmw_attributes_site)
label(bmw_skill_cooldown_entry)
label(bmw_skill_cooldown_original)
label(bmw_skill_cooldown_resume)
label(bmw_skill_cooldown_saved)
label(bmw_skill_cooldown_marker)
label(bmw_longest_kept_cooldown)
label(bmw_short_cooldown)

bmw_skill_cooldown_mem:
bmw_skill_cooldown_entry:
  cmp dword ptr [bmw_spell_cooldown],1
  jne bmw_skill_cooldown_original
  comiss xmm0,dword ptr [bmw_longest_kept_cooldown]
  jbe bmw_skill_cooldown_original
  push rax
  mov rax,[bmw_player_actor]
  cmp [rsi+0x10],rax
  pop rax
  jne bmw_skill_cooldown_original
  movss xmm0,dword ptr [bmw_short_cooldown]

bmw_skill_cooldown_original: // filled in by detour.lua
  nop 0x10
  jmp qword ptr [bmw_skill_cooldown_resume]

align 0x10
bmw_skill_cooldown_resume:
  dq 0

bmw_skill_cooldown_saved:
  dq 0,0

bmw_skill_cooldown_marker:
  db 44 46 D1 F1

bmw_longest_kept_cooldown:
  dd 0x40000000

bmw_short_cooldown:
  dd 0x3DCCCCCD

registersymbol(bmw_skill_cooldown_entry)
registersymbol(bmw_skill_cooldown_original)
registersymbol(bmw_skill_cooldown_resume)
registersymbol(bmw_skill_cooldown_saved)
registersymbol(bmw_skill_cooldown_marker)

[DISABLE]
// Finds the jump that detour.lua wrote and puts the original code back.
aobscanmodule(bmw_skill_cooldown_site,b1-Win64-Shipping.exe,E9 ?? ?? ?? ?? 44 46 D1 F1)
bmw_skill_cooldown_site:
  readmem(bmw_skill_cooldown_saved,16)

unregistersymbol(bmw_skill_cooldown_marker)
unregistersymbol(bmw_skill_cooldown_saved)
unregistersymbol(bmw_skill_cooldown_resume)
unregistersymbol(bmw_skill_cooldown_original)
unregistersymbol(bmw_skill_cooldown_entry)
dealloc(bmw_skill_cooldown_mem)
