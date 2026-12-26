[ENABLE]
aobscanmodule(sd_face_meter_hook_site,SDHDShip.exe,0F 28 C6 F3 0F 58 C7 E8)
assert(sd_face_meter_hook_site,0F 28 C6 F3 0F 58 C7)
alloc(sd_face_meter_hook_mem,0x1000,sd_face_meter_hook_site)
label(sd_face_meter_hook_return)
label(sd_face_meter_hook_code)
label(sd_facemeter)
label(sd_facemeter_duration)
label(sd_face_meter_hook_float_9999999)
label(sd_face_meter_hook_tmp_600)

sd_face_meter_hook_mem:
  comiss xmm7,[sd_face_meter_hook_tmp_600]
  jbe @f
  cmp dword ptr [sd_facemeter],0x1
  jne sd_face_meter_hook_code
  movss xmm7,[sd_face_meter_hook_float_9999999]
  jmp sd_face_meter_hook_code
@@:
  cmp dword ptr [sd_facemeter_duration],0x1
  jne sd_face_meter_hook_code
  xorps xmm7,xmm7

sd_face_meter_hook_code:
  movaps xmm0,xmm6
  addss xmm0,xmm7
  jmp sd_face_meter_hook_return

align 0x10
sd_facemeter:
  dd 0

sd_facemeter_duration:
  dd 0

align 0x10
sd_face_meter_hook_float_9999999:
  dd (float)9999999

align 0x10
sd_face_meter_hook_tmp_600:
  dq 0 0

sd_face_meter_hook_site:
  jmp sd_face_meter_hook_mem
  nop 0x2
sd_face_meter_hook_return:
registersymbol(sd_face_meter_hook_site)
registersymbol(sd_facemeter)
registersymbol(sd_facemeter_duration)

[DISABLE]
sd_face_meter_hook_site:
  db 0F 28 C6 F3 0F 58 C7
unregistersymbol(sd_facemeter_duration)
unregistersymbol(sd_facemeter)
unregistersymbol(sd_face_meter_hook_site)
dealloc(sd_face_meter_hook_mem)
