[ENABLE]
aobscanmodule(dlb_xp_runtime_site,gamedll_ph_x64_rwdi.dll,4C 8B 7F 18 4C 3B F8 77 ?? 49 8D 04 1F EB)
assert(dlb_xp_runtime_site,4C 8B 7F 18 4C 3B F8)
alloc(dlb_xp_runtime_mem,4096,dlb_xp_runtime_site)
label(dlb_xp_runtime_return)
label(dlb_xp_runtime_saved)
label(dlb_xp_runtime_infinite)
label(dlb_xp_runtime_done)
label(dlb_infinite_xp)
label(dlb_xp_multiplier)

dlb_xp_runtime_mem:
push rdx
  mov r15,[rdi+0x18]
  test r15,r15
  jle dlb_xp_runtime_done
  test rbx,rbx
  jle dlb_xp_runtime_done
  cmp dword ptr [dlb_xp_multiplier],0
  jle dlb_xp_runtime_infinite
  push rbx
  fild qword ptr [rsp]
  fmul dword ptr [dlb_xp_multiplier]
  fistp qword ptr [rsp]
  pop rbx
dlb_xp_runtime_infinite:
  cmp dword ptr [dlb_infinite_xp],1
  jne dlb_xp_runtime_done
  mov edx,#999999999
  cmp r15,rdx
  jae dlb_xp_runtime_done
  mov r15,rdx
dlb_xp_runtime_done:
  pop rdx
  cmp r15,rax
  jmp dlb_xp_runtime_return

dlb_xp_runtime_saved:
  readmem(dlb_xp_runtime_site,7)

align 4
dlb_infinite_xp:
  dd 0
dlb_xp_multiplier:
  dd (float)1.0

dlb_xp_runtime_site:
  jmp dlb_xp_runtime_mem
  nop 2
dlb_xp_runtime_return:
registersymbol(dlb_xp_runtime_site)
registersymbol(dlb_xp_runtime_saved)
registersymbol(dlb_infinite_xp)
registersymbol(dlb_xp_multiplier)

[DISABLE]
dlb_xp_runtime_site:
  readmem(dlb_xp_runtime_saved,7)
unregistersymbol(dlb_xp_multiplier)
unregistersymbol(dlb_infinite_xp)
unregistersymbol(dlb_xp_runtime_saved)
unregistersymbol(dlb_xp_runtime_site)
dealloc(dlb_xp_runtime_mem)
