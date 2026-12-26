[ENABLE]
aobscanmodule(dl1_grappling_hook_no_cooldown_site,gamedll_x64_rwdi.dll,F3 0F 10 43 40 F3 0F 5E C2 F3 0F 5D)
assert(dl1_grappling_hook_no_cooldown_site,F3 0F 10 43 40)
alloc(dl1_grappling_hook_no_cooldown_mem,0x1000,dl1_grappling_hook_no_cooldown_site)
label(dl1_grappling_hook_no_cooldown_return)

dl1_grappling_hook_no_cooldown_mem:
  movss xmm0,xmm2
  movss [rbx+0x40],xmm0
  jmp dl1_grappling_hook_no_cooldown_return

dl1_grappling_hook_no_cooldown_site:
  jmp dl1_grappling_hook_no_cooldown_mem
dl1_grappling_hook_no_cooldown_return:

registersymbol(dl1_grappling_hook_no_cooldown_site)

[DISABLE]
dl1_grappling_hook_no_cooldown_site:
  db F3 0F 10 43 40

unregistersymbol(dl1_grappling_hook_no_cooldown_site)
dealloc(dl1_grappling_hook_no_cooldown_mem)
