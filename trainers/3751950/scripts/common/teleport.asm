[ENABLE]
aobscanmodule(acbf_location_site,ACBlackFlag.exe,C5 F8 28 70 50 E8 ?? ?? ?? ?? ?? 8B ?? 08 ?? C1 ?? 05 ?? 81)
assert(acbf_location_site,C5 F8 28 70 50)
alloc(acbf_location_mem,0x1000,acbf_location_site)
label(acbf_location_teleport)
label(acbf_location_marker)
label(acbf_location_apply)
label(acbf_location_code)
label(acbf_location_return)
label(acbf_location_saved)
label(acbf_location_slot)
label(acbf_save_location)
label(acbf_teleport_saved)
label(acbf_teleport_marker)
label(acbf_marker_location)
label(acbf_saved_locations)
aobscanmodule(acbf_marker_scan,ACBlackFlag.exe,48 8B ?? ?? ?? ?? ?? C5 F8 28 3C 08 ?? 8B ?? ?? ?? ?? ?? ?? 85)
aobscanregion(acbf_marker_site,acbf_marker_scan+0x7,acbf_marker_scan+0xB,C5 F8 28 3C 08)
assert(acbf_marker_site,C5 F8 28 3C 08)
alloc(acbf_marker_mem,0x1000,acbf_marker_site)
label(acbf_marker_return)
label(acbf_marker_saved)

acbf_location_mem:
  pushfq
  push rcx
  push rdx
  mov ecx,[acbf_location_slot]
  and ecx,0xF
  shl ecx,4
  mov rdx,acbf_saved_locations
  add rcx,rdx
  cmp dword ptr [acbf_save_location],1
  jne acbf_location_teleport
  mov dword ptr [acbf_save_location],0
  movups xmm6,[rax+0x50]
  movups [rcx],xmm6

acbf_location_teleport:
  cmp dword ptr [acbf_teleport_saved],1
  jne acbf_location_marker
  mov dword ptr [acbf_teleport_saved],0
  jmp acbf_location_apply

acbf_location_marker:
  cmp dword ptr [acbf_teleport_marker],1
  jne acbf_location_code
  mov dword ptr [acbf_teleport_marker],0
  mov rcx,acbf_marker_location

acbf_location_apply:
  mov rdx,[rcx]
  test rdx,rdx // nothing saved or no marker yet
  je acbf_location_code
  mov [rax+0x50],rdx
  mov edx,[rcx+8]
  mov [rax+0x58],edx

acbf_location_code:
  pop rdx
  pop rcx
  popfq
  readmem(acbf_location_site,5)
  jmp acbf_location_return

acbf_location_saved:
  readmem(acbf_location_site,5)

align 0x10
acbf_location_slot:
  dd 0

acbf_save_location:
  dd 0

acbf_teleport_saved:
  dd 0

acbf_teleport_marker:
  dd 0

acbf_marker_location:
  dd 0 0 0 0

acbf_saved_locations:
  dd 0 0 0 0
  dd 0 0 0 0
  dd 0 0 0 0
  dd 0 0 0 0
  dd 0 0 0 0
  dd 0 0 0 0
  dd 0 0 0 0
  dd 0 0 0 0
  dd 0 0 0 0
  dd 0 0 0 0
  dd 0 0 0 0
  dd 0 0 0 0
  dd 0 0 0 0
  dd 0 0 0 0
  dd 0 0 0 0
  dd 0 0 0 0


acbf_marker_mem:
  readmem(acbf_marker_site,5)
  movups [acbf_marker_location],xmm7
  jmp acbf_marker_return

acbf_marker_saved:
  readmem(acbf_marker_site,5)

acbf_location_site:
  jmp acbf_location_mem
acbf_location_return:

acbf_marker_site:
  jmp acbf_marker_mem
acbf_marker_return:

registersymbol(acbf_location_site)
registersymbol(acbf_location_saved)
registersymbol(acbf_location_slot)
registersymbol(acbf_save_location)
registersymbol(acbf_teleport_saved)
registersymbol(acbf_teleport_marker)
registersymbol(acbf_marker_location)
registersymbol(acbf_saved_locations)
registersymbol(acbf_marker_site)
registersymbol(acbf_marker_saved)

[DISABLE]
acbf_location_site:
  readmem(acbf_location_saved,5)

acbf_marker_site:
  readmem(acbf_marker_saved,5)

unregistersymbol(acbf_saved_locations)
unregistersymbol(acbf_marker_location)
unregistersymbol(acbf_teleport_marker)
unregistersymbol(acbf_teleport_saved)
unregistersymbol(acbf_save_location)
unregistersymbol(acbf_location_slot)
unregistersymbol(acbf_location_saved)
unregistersymbol(acbf_location_site)
unregistersymbol(acbf_marker_saved)
unregistersymbol(acbf_marker_site)
dealloc(acbf_location_mem)
dealloc(acbf_marker_mem)
