[ENABLE]
aobscanmodule(fl_player_scan,007FirstLight.exe,44 0F B7 F3 ?? 8B ?? ?? 0F AF ?? ?? ?? 00 00 48 03 ?? ?? ?? 00 00 ?? ?? 10)
aobscanregion(fl_player_site,fl_player_scan+0xF,fl_player_scan+0x15,48 03 ?? ?? ?? 00 00)
assert(fl_player_site,48 03 ?? ?? ?? 00 00)
alloc(fl_player_mem,0x1000,fl_player_site)
label(fl_player_refill)
label(fl_player_code)
label(fl_player_return)
label(fl_player_saved)
label(fl_player_id)
label(fl_infinite_health)

fl_player_mem:
  readmem(fl_player_site,7)
  mov [fl_player_id],ebx
  cmp dword ptr [fl_infinite_health],1
  jne fl_player_code
  push rax
  push rcx
  mov rax,fl_player_site
  xor ecx,ecx
  cmp byte ptr [rax+0xA],0x42
  jne fl_player_refill
  movsx rcx,byte ptr [rax+0xB]

fl_player_refill:
  mov eax,[rdx+rcx+4]
  mov [rdx+rcx],eax
  pop rcx
  pop rax

fl_player_code:
  jmp fl_player_return

fl_player_saved:
  readmem(fl_player_site,7)

align 0x10
fl_player_id:
  dd 0

fl_infinite_health:
  dd 0

fl_player_site:
  jmp fl_player_mem
  nop 0x2
fl_player_return:

registersymbol(fl_player_site)
registersymbol(fl_player_saved)
registersymbol(fl_player_id)
registersymbol(fl_infinite_health)

[DISABLE]
fl_player_site:
  readmem(fl_player_saved,7)

unregistersymbol(fl_infinite_health)
unregistersymbol(fl_player_id)
unregistersymbol(fl_player_saved)
unregistersymbol(fl_player_site)
dealloc(fl_player_mem)
