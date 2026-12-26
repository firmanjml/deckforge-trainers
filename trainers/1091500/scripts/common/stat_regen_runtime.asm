[ENABLE]
aobscanmodule(cp_stat_regen_scan,Cyberpunk2077.exe,44 0F 28 C1 0F 84 ?? ?? 00 00 F3 0F 10 B1 ?? ?? 00 00 0F 28 ?? E8)
aobscanregion(cp_stat_regen_site,cp_stat_regen_scan+0xA,cp_stat_regen_scan+0x11,F3 0F 10 B1 ?? ?? 00 00)
assert(cp_stat_regen_site,F3 0F 10 B1 ?? ?? 00 00)
alloc(cp_stat_regen_mem,0x1000,cp_stat_regen_site)
label(cp_stat_regen_return)
label(cp_stat_regen_saved)
label(cp_stat_regen_skip_health)
label(cp_stat_regen_skip_stamina)
label(cp_stat_regen_skip_ram)
label(cp_stat_regen_setmax)
label(cp_stat_regen_code)
label(cp_stamina)
label(cp_ram)
label(cp_refill_ram)
label(cp_stat_regen_float_9999)
label(cp_stat_regen_float_0)

cp_stat_regen_mem:
  db F3 0F 10 B1 // movss xmm6,[rcx+s1]
  readmem(cp_stat_regen_scan+0xE,4)
  push rax
  mov rax,[cp_playerpointer]
  cmp rax,rcx
  jne cp_stat_regen_skip_health
@@:
  jmp cp_stat_regen_code

cp_stat_regen_skip_health:
  cmp dword ptr [rcx+0x30],0x23
  jne cp_stat_regen_skip_stamina
  cmp dword ptr [cp_stamina],0x1
  jne @f
  jmp cp_stat_regen_setmax
@@:
  jmp cp_stat_regen_code

cp_stat_regen_skip_stamina:
  cmp dword ptr [rcx+0x30],0x16
  jne cp_stat_regen_skip_ram
  cmp dword ptr [cp_ram],0x1
  jne @f
  jmp cp_stat_regen_setmax
@@:
  cmp dword ptr [cp_refill_ram],0x1
  jne @f
  mov dword ptr [cp_refill_ram],0x0
  movss xmm8,[cp_stat_regen_float_9999]
@@:

cp_stat_regen_skip_ram:
  jmp cp_stat_regen_code

cp_stat_regen_setmax:
  comiss xmm6,[cp_stat_regen_float_9999]
  jae cp_stat_regen_code
  movss xmm6,[cp_stat_regen_float_9999]
  db F3 0F 11 B1 // movss [rcx+s1],xmm6
  readmem(cp_stat_regen_scan+0xE,4)

cp_stat_regen_code:
  pop rax
  jmp cp_stat_regen_return

align 0x10
cp_stamina:
  dd 0

cp_ram:
  dd 0

cp_refill_ram:
  dd 0

align 0x10
cp_stat_regen_float_9999:
  dd (float)9999

cp_stat_regen_float_0:
  dd 0

cp_stat_regen_saved:
  readmem(cp_stat_regen_site,8)

cp_stat_regen_site:
  jmp cp_stat_regen_mem
  nop 0x3
cp_stat_regen_return:
registersymbol(cp_stat_regen_site)
registersymbol(cp_stat_regen_saved)
registersymbol(cp_stamina)
registersymbol(cp_ram)
registersymbol(cp_refill_ram)

[DISABLE]
cp_stat_regen_site:
  readmem(cp_stat_regen_saved,8)
unregistersymbol(cp_refill_ram)
unregistersymbol(cp_ram)
unregistersymbol(cp_stamina)
unregistersymbol(cp_stat_regen_saved)
unregistersymbol(cp_stat_regen_site)
dealloc(cp_stat_regen_mem)
