[ENABLE]
aobscanmodule(sht_flashlight_scan,Townfall-Win64-Shipping.exe,80 ?? 01 E8 ?? ?? ?? ?? F3 0F 10 8E ?? ?? 00 00 ?? 8B ?? ?? ?? 00 00 E8)
aobscanregion(sht_flashlight_site,sht_flashlight_scan+0x8,sht_flashlight_scan+0xF,F3 0F 10 8E ?? ?? 00 00)
assert(sht_flashlight_site,F3 0F 10 8E ?? ?? 00 00)
alloc(sht_flashlight_mem,0x1000,sht_flashlight_site)
label(sht_flashlight_apply)
label(sht_flashlight_code)
label(sht_flashlight_return)
label(sht_flashlight_saved)
label(sht_default_intensity)
label(sht_default_radius)
label(sht_flashlight_factor)
label(sht_flashlight_brightness)
label(sht_intensity_offset)
label(sht_radius_offset)

sht_flashlight_mem:
  push rax
  mov eax,[sht_flashlight_brightness]
  test eax,eax
  js sht_flashlight_code
  jne sht_flashlight_apply
  mov dword ptr [sht_flashlight_brightness],0xFFFFFFFF
  mov eax,0x3F800000 // 1.0

sht_flashlight_apply:
  mov [sht_flashlight_factor],eax
  mov eax,[sht_intensity_offset]
  test eax,eax
  je sht_flashlight_code
  movss xmm1,dword ptr [sht_default_intensity]
  mulss xmm1,dword ptr [sht_flashlight_factor]
  movss dword ptr [rsi+rax],xmm1
  mov eax,[sht_radius_offset]
  test eax,eax
  je sht_flashlight_code
  movss xmm1,dword ptr [sht_default_radius]
  mulss xmm1,dword ptr [sht_flashlight_factor]
  movss dword ptr [rsi+rax],xmm1

sht_flashlight_code:
  pop rax
  readmem(sht_flashlight_site,8)
  jmp sht_flashlight_return

sht_flashlight_saved:
  readmem(sht_flashlight_site,8)

align 0x10
sht_default_intensity:
  dd 0x40E00000

sht_default_radius:
  dd 0x449C4000

sht_flashlight_factor:
  dd 0x3F800000

sht_flashlight_brightness:
  dd 0xFFFFFFFF

sht_intensity_offset:
  dd 0

sht_radius_offset:
  dd 0

sht_flashlight_site:
  jmp sht_flashlight_mem
  nop 0x3
sht_flashlight_return:

registersymbol(sht_flashlight_site)
registersymbol(sht_flashlight_saved)
registersymbol(sht_flashlight_brightness)
registersymbol(sht_intensity_offset)
registersymbol(sht_radius_offset)

[DISABLE]
sht_flashlight_site:
  readmem(sht_flashlight_saved,8)

unregistersymbol(sht_radius_offset)
unregistersymbol(sht_intensity_offset)
unregistersymbol(sht_flashlight_brightness)
unregistersymbol(sht_flashlight_saved)
unregistersymbol(sht_flashlight_site)
dealloc(sht_flashlight_mem)
