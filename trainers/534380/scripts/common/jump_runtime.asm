[ENABLE]
aobscanmodule(dl2_jump_runtime_site,gamedll_ph_x64_rwdi.dll,44 0F 2F 80 ?? ?? 00 00 73 ?? BA ?? ?? 00 00 ?? ?? ?? E8)
assert(dl2_jump_runtime_site,44 0F 2F 80 ?? ?? 00 00)
alloc(dl2_jump_runtime_mem,4096,dl2_jump_runtime_site)
label(dl2_jump_runtime_multiply)
label(dl2_jump_runtime_done)
label(dl2_jump_runtime_multiplier)
label(dl2_jump_runtime_default)
label(dl2_jump_runtime_saved)
label(dl2_jump_runtime_return)

dl2_jump_runtime_mem:
push rdx
  mov edx,[dl2_jump_runtime_saved+4]
  lea rdx,[rax+rdx]
  cmp dword ptr [dl2_jump_runtime_multiplier],0
  js dl2_jump_runtime_done
  jne dl2_jump_runtime_multiply
  mov dword ptr [dl2_jump_runtime_multiplier],-1
  fld dword ptr [dl2_jump_runtime_default]
  fstp dword ptr [rdx]
  jmp dl2_jump_runtime_done
dl2_jump_runtime_multiply:
  fld dword ptr [dl2_jump_runtime_default]
  fmul dword ptr [dl2_jump_runtime_multiplier]
  fstp dword ptr [rdx]
dl2_jump_runtime_done:
  pop rdx
  readmem(dl2_jump_runtime_site,8)
  jmp dl2_jump_runtime_return

align 8
dl2_jump_runtime_multiplier:
  dd 0xFFFFFFFF // -1: leave the game value alone
dl2_jump_runtime_default:
  dd (float)4.849999905
dl2_jump_runtime_saved:
  readmem(dl2_jump_runtime_site,8)

dl2_jump_runtime_site:
  jmp dl2_jump_runtime_mem
  nop 3
dl2_jump_runtime_return:

registersymbol(dl2_jump_runtime_site)
registersymbol(dl2_jump_runtime_saved)
registersymbol(dl2_jump_runtime_multiplier)

[DISABLE]
dl2_jump_runtime_site:
  readmem(dl2_jump_runtime_saved,8)
unregistersymbol(dl2_jump_runtime_multiplier)
unregistersymbol(dl2_jump_runtime_saved)
unregistersymbol(dl2_jump_runtime_site)
dealloc(dl2_jump_runtime_mem)
