[ENABLE]
aobscanmodule(doom_infinite_blood_punch_site,DOOMEternalx64vk.exe,F3 0F 2C 8A ?? ?? ?? 00 85 C9 7E ?? 48 85 ?? 74 ?? 40 ?? 01 EB)
assert(doom_infinite_blood_punch_site,F3 0F 2C 8A ?? ?? ?? 00)
alloc(doom_infinite_blood_punch_mem,0x1000,doom_infinite_blood_punch_site)
label(doom_infinite_blood_punch_return)
label(doom_infinite_blood_punch_saved)

doom_infinite_blood_punch_mem:
  db C7 82 // mov dword ptr [rdx], 0x41200000 <s1>
  readmem(doom_infinite_blood_punch_site+0x4,3)
  db 00 00 00 20 41
  db F3 0F 2C 8A // cvttss2si ecx, dword ptr [rdx] <s1>
  readmem(doom_infinite_blood_punch_site+0x4,3)
  db 00
  jmp doom_infinite_blood_punch_return

doom_infinite_blood_punch_saved:
  readmem(doom_infinite_blood_punch_site,8)

doom_infinite_blood_punch_site:
  jmp doom_infinite_blood_punch_mem
  nop 0x3
doom_infinite_blood_punch_return:

registersymbol(doom_infinite_blood_punch_site)
registersymbol(doom_infinite_blood_punch_saved)

[DISABLE]
doom_infinite_blood_punch_site:
  readmem(doom_infinite_blood_punch_saved,8)

unregistersymbol(doom_infinite_blood_punch_saved)
unregistersymbol(doom_infinite_blood_punch_site)
dealloc(doom_infinite_blood_punch_mem)
