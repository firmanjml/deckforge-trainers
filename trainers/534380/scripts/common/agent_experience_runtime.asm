[ENABLE]
aobscanmodule(dl2_agent_experience_runtime_site,gamedll_ph_x64_rwdi.dll,8B 87 ?? ?? 00 00 ?? 8D ?? 24 ?? 89 ?? 24 ?? ?? 8B ?? E8 ?? ?? ?? ?? 8B ?? ?? ?? 00 00 ?? ?? ?? FF)
assert(dl2_agent_experience_runtime_site,8B 87 ?? ?? 00 00)
alloc(dl2_agent_experience_runtime_mem,4096,dl2_agent_experience_runtime_site)
label(dl2_agent_experience_runtime_done)
label(dl2_agent_experience_runtime_request)
label(dl2_agent_experience_runtime_saved)
label(dl2_agent_experience_runtime_return)

dl2_agent_experience_runtime_mem:
pushfq
  push rdx
  push rcx
  mov edx,[dl2_agent_experience_runtime_request]
  cmp edx,0
  jle dl2_agent_experience_runtime_done
  mov dword ptr [dl2_agent_experience_runtime_request],0
  mov ecx,[dl2_agent_experience_runtime_saved+2]
  mov [rdi+rcx],edx
dl2_agent_experience_runtime_done:
  pop rcx
  pop rdx
  popfq
  readmem(dl2_agent_experience_runtime_site,6)
  jmp dl2_agent_experience_runtime_return

align 8
dl2_agent_experience_runtime_request:
  dd 0
dl2_agent_experience_runtime_saved:
  readmem(dl2_agent_experience_runtime_site,6)

dl2_agent_experience_runtime_site:
  jmp dl2_agent_experience_runtime_mem
  nop 1
dl2_agent_experience_runtime_return:

registersymbol(dl2_agent_experience_runtime_site)
registersymbol(dl2_agent_experience_runtime_saved)
registersymbol(dl2_agent_experience_runtime_request)

[DISABLE]
dl2_agent_experience_runtime_site:
  readmem(dl2_agent_experience_runtime_saved,6)
unregistersymbol(dl2_agent_experience_runtime_request)
unregistersymbol(dl2_agent_experience_runtime_saved)
unregistersymbol(dl2_agent_experience_runtime_site)
dealloc(dl2_agent_experience_runtime_mem)
