[ENABLE]
aobscanmodule(sd_no_reload_scan,SDHDShip.exe,8B ?? ?? ?? 00 00 8B 84 91 D4 00 00 00 C3)
aobscanregion(sd_no_reload_site,sd_no_reload_scan+0x6,sd_no_reload_scan+0xC,8B 84 91 D4 00 00 00)
assert(sd_no_reload_site,8B 84 91 D4 00 00 00)
alloc(sd_no_reload_mem,0x1000,sd_no_reload_site)
label(sd_no_reload_return)
label(sd_no_reload_code)

sd_no_reload_mem:
  mov rax,sd_aobammo_return
  lea rax,[rax+0xB]
  cmp [rsp],rax
  jne sd_no_reload_code
  mov dword ptr [rcx+rdx*4+0xD4],#99

sd_no_reload_code:
  mov eax,[rcx+rdx*4+0xD4]
  jmp sd_no_reload_return

sd_no_reload_site:
  jmp sd_no_reload_mem
  nop 0x2
sd_no_reload_return:
registersymbol(sd_no_reload_site)

[DISABLE]
sd_no_reload_site:
  db 8B 84 91 D4 00 00 00
unregistersymbol(sd_no_reload_site)
dealloc(sd_no_reload_mem)
