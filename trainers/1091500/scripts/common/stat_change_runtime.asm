[ENABLE]
aobscanmodule(cp_stat_change_site,Cyberpunk2077.exe,F3 0F 58 CE 45 33 C9 48 8B CB E8 ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? ?? 44 8B C6 E8)
assert(cp_stat_change_site,F3 0F 58 CE 45 33 C9)
alloc(cp_stat_change_mem,0x1000,cp_stat_change_site)
label(cp_stat_change_return)
label(cp_stat_change_notplayer)
label(cp_stat_change_skip_health)
label(cp_stat_change_preventdecreases)
label(cp_stat_change_code)
label(cp_healings)
label(cp_grenades)
label(cp_projectile_launcher)
label(cp_ohk)
label(cp_dmgmul)
label(cp_defmul)
label(cp_stat_change_maxvalue)
label(cp_stat_change_minvalue)
label(cp_stat_change_float_0)

cp_stat_change_mem:
  comiss xmm6,[cp_stat_change_float_0]
  jae cp_stat_change_code
  xor r9d,r9d
  cmp esi,0x0F
  jne @f
  mov r9d,[cp_grenades]
  jmp cp_stat_change_preventdecreases
@@:
  cmp esi,0x1D
  jne @f
  mov r9d,[cp_projectile_launcher]
  jmp cp_stat_change_preventdecreases
@@:
  cmp esi,0x10
  jne @f
  mov r9d,[cp_healings]
  jmp cp_stat_change_preventdecreases
@@:
  cmp esi,0x11
  jne cp_stat_change_skip_health
  mov r9,cp_playerpointer
  cmp [r9],rbx
  jne cp_stat_change_notplayer
  cmp dword ptr [cp_defmul],0x0
  je @f
  divss xmm6,[cp_defmul]
@@:
  mov r9,cp_health
  cmp dword ptr [r9],0x1
  jne @f
  movss xmm6,[cp_stat_change_maxvalue]
@@:
  jmp cp_stat_change_code

cp_stat_change_notplayer:
  cmp dword ptr [cp_dmgmul],0x0
  je @f
  mulss xmm6,[cp_dmgmul]
@@:
  cmp dword ptr [cp_ohk],0x1
  jne @f
  movss xmm6,[cp_stat_change_minvalue]
@@:
  jmp cp_stat_change_code

cp_stat_change_skip_health:
  jmp cp_stat_change_code

cp_stat_change_preventdecreases:
  cmp r9d,0x1
  jne cp_stat_change_code
  xorps xmm6,xmm6

cp_stat_change_code:
  addss xmm1,xmm6
  xor r9d,r9d
  jmp cp_stat_change_return

align 0x10
cp_healings:
  dd 0

cp_grenades:
  dd 0

cp_projectile_launcher:
  dd 0

cp_ohk:
  dd 0

cp_dmgmul:
  dd 0

cp_defmul:
  dd 0

align 0x10
cp_stat_change_maxvalue:
  dd (float)9999

cp_stat_change_minvalue:
  dd (float)-9999

cp_stat_change_float_0:
  dd (float)0

cp_stat_change_site:
  jmp cp_stat_change_mem
  nop 0x2
cp_stat_change_return:
registersymbol(cp_stat_change_site)
registersymbol(cp_healings)
registersymbol(cp_grenades)
registersymbol(cp_projectile_launcher)
registersymbol(cp_ohk)
registersymbol(cp_dmgmul)
registersymbol(cp_defmul)

[DISABLE]
cp_stat_change_site:
  db F3 0F 58 CE 45 33 C9
unregistersymbol(cp_defmul)
unregistersymbol(cp_dmgmul)
unregistersymbol(cp_ohk)
unregistersymbol(cp_projectile_launcher)
unregistersymbol(cp_grenades)
unregistersymbol(cp_healings)
unregistersymbol(cp_stat_change_site)
dealloc(cp_stat_change_mem)
