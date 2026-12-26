[ENABLE]
aobscanmodule(bl3_money_reward_site,Borderlands3.exe,0F 5B C9 F3 0F 59 C1 F3 0F 2C ?? 0F 84 ?? ?? 00 00 48 ?? ?? ?? ?? 00 00 48 85)
assert(bl3_money_reward_site,0F 5B C9 F3 0F 59 C1)
alloc(bl3_money_reward_mem,0x1000,bl3_money_reward_site)
label(bl3_money_reward_at_15)
label(bl3_money_reward_return)
label(bl3_money_multiplier)

bl3_money_reward_mem:
  pushfq
  db 0F 5B C9 // cvtdq2ps xmm1, xmm1
  cmp dword ptr [bl3_money_multiplier],0
  je bl3_money_reward_at_15
  mulss xmm1,dword ptr [bl3_money_multiplier]

bl3_money_reward_at_15:
  mulss xmm0,xmm1
  popfq
  jmp bl3_money_reward_return

align 0x10
bl3_money_multiplier:
  dd 0

bl3_money_reward_site:
  jmp bl3_money_reward_mem
  nop 0x2
bl3_money_reward_return:

registersymbol(bl3_money_reward_site)
registersymbol(bl3_money_multiplier)

[DISABLE]
bl3_money_reward_site:
  db 0F 5B C9 F3 0F 59 C1

unregistersymbol(bl3_money_multiplier)
unregistersymbol(bl3_money_reward_site)
dealloc(bl3_money_reward_mem)
