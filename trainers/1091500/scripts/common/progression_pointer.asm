[ENABLE]
aobscanmodule(cp_progression_pointer_site,Cyberpunk2077.exe,48 8B 0E 4C 8B C0 ?? 8B ?? ?? 8B ?? ?? FF ?? ?? ?? 8B ?? 24)
assert(cp_progression_pointer_site,48 8B 0E 4C 8B C0)
alloc(cp_progression_pointer_mem,0x1000,cp_progression_pointer_site)
label(cp_progression_pointer_return)
label(cp_progression_pointer_islevel)
label(cp_progression_pointer_isstreetcred)
label(cp_progression_pointer_isskill_1)
label(cp_progression_pointer_isskill_2)
label(cp_progression_pointer_isskill_3)
label(cp_progression_pointer_isskill_4)
label(cp_progression_pointer_isskill_5)
label(cp_progression_pointer_check_points)
label(cp_progression_pointer_isattributes)
label(cp_progression_pointer_isperks)
label(cp_progression_pointer_isrelics)
label(cp_progression_pointer_edit_statvalue)
label(cp_progression_pointer_edit_points)
label(cp_progression_pointer_code)
label(cp_attributes)
label(cp_perks)
label(cp_level)
label(cp_streetcredlevel)
label(cp_relics)
label(cp_skill_lv_1)
label(cp_skill_lv_2)
label(cp_skill_lv_3)
label(cp_skill_lv_4)
label(cp_skill_lv_5)
label(cp_statsbase)

cp_progression_pointer_mem:
  mov rcx,[rsi]
  mov r8,rax
  push rax
  push rbx
  sub rax,rsp
  test rax,rax
  jns @f
  neg rax
@@:
  cmp rax,0x10000
  jb cp_progression_pointer_code
  mov rax,0x5E786407AC10FD38
  cmp [rsi+0x8],rax
  jne cp_progression_pointer_check_points
  cmp dword ptr [rsi+0x20],0x4
  jne cp_progression_pointer_code
  lea rbx,[r8-0x264]
  mov [cp_statsbase],rbx
  mov ebx,[r8-0x4]
  cmp ebx,#14
  je cp_progression_pointer_islevel
  cmp ebx,#17
  je cp_progression_pointer_isstreetcred
  cmp ebx,#5
  je cp_progression_pointer_isskill_1
  cmp ebx,#12
  je cp_progression_pointer_isskill_2
  cmp ebx,#15
  je cp_progression_pointer_isskill_3
  cmp ebx,#18
  je cp_progression_pointer_isskill_4
  cmp ebx,#19
  je cp_progression_pointer_isskill_5
  jmp cp_progression_pointer_code

cp_progression_pointer_islevel:
  lea rbx,[cp_level]
  jmp cp_progression_pointer_edit_statvalue

cp_progression_pointer_isstreetcred:
  lea rbx,[cp_streetcredlevel]
  jmp cp_progression_pointer_edit_statvalue

cp_progression_pointer_isskill_1:
  lea rbx,[cp_skill_lv_1]
  jmp cp_progression_pointer_edit_statvalue

cp_progression_pointer_isskill_2:
  lea rbx,[cp_skill_lv_2]
  jmp cp_progression_pointer_edit_statvalue

cp_progression_pointer_isskill_3:
  lea rbx,[cp_skill_lv_3]
  jmp cp_progression_pointer_edit_statvalue

cp_progression_pointer_isskill_4:
  lea rbx,[cp_skill_lv_4]
  jmp cp_progression_pointer_edit_statvalue

cp_progression_pointer_isskill_5:
  lea rbx,[cp_skill_lv_5]
  jmp cp_progression_pointer_edit_statvalue

cp_progression_pointer_check_points:
  cmp dword ptr [cp_attributes],-0x1
  jne @f
  cmp dword ptr [cp_perks],-0x1
  jne @f
  cmp dword ptr [cp_relics],-0x1
  je cp_progression_pointer_code
@@:
  mov rax,0x6074BCB8FC388F56
  cmp [rsi+0x8],rax
  jne cp_progression_pointer_code
  cmp dword ptr [rsi+0x20],0x8
  jne cp_progression_pointer_code
  mov ebx,[r8-0x8]
  cmp ebx,0x0
  je cp_progression_pointer_isattributes
  cmp ebx,0x2
  je cp_progression_pointer_isperks
  cmp ebx,0x1
  je cp_progression_pointer_isrelics
  jmp cp_progression_pointer_code

cp_progression_pointer_isattributes:
  lea rbx,[cp_attributes]
  jmp cp_progression_pointer_edit_points

cp_progression_pointer_isperks:
  lea rbx,[cp_perks]
  jmp cp_progression_pointer_edit_points

cp_progression_pointer_isrelics:
  lea rbx,[cp_relics]
  jmp cp_progression_pointer_edit_points

cp_progression_pointer_edit_statvalue:
  mov eax,[rbx]
  cmp eax,0x0
  jle cp_progression_pointer_code
  mov [r8],eax
  mov dword ptr [rbx],-0x1
  jmp cp_progression_pointer_code

cp_progression_pointer_edit_points:
  mov eax,[rbx]
  cmp eax,-0x1
  je cp_progression_pointer_code
  mov [r8],eax
  mov dword ptr [rbx],-0x1

cp_progression_pointer_code:
  pop rbx
  pop rax
  jmp cp_progression_pointer_return

align 0x10
cp_attributes:
  dd 0xFFFFFFFF

cp_perks:
  dd 0xFFFFFFFF

cp_level:
  dd 0xFFFFFFFF

cp_streetcredlevel:
  dd 0xFFFFFFFF

cp_relics:
  dd 0xFFFFFFFF

cp_skill_lv_1:
  dd 0xFFFFFFFF

cp_skill_lv_2:
  dd 0xFFFFFFFF

cp_skill_lv_3:
  dd 0xFFFFFFFF

cp_skill_lv_4:
  dd 0xFFFFFFFF

cp_skill_lv_5:
  dd 0xFFFFFFFF

align 0x10
cp_statsbase:
  dq 0

cp_progression_pointer_site:
  jmp cp_progression_pointer_mem
  nop 0x1
cp_progression_pointer_return:
registersymbol(cp_progression_pointer_site)
registersymbol(cp_attributes)
registersymbol(cp_perks)
registersymbol(cp_level)
registersymbol(cp_streetcredlevel)
registersymbol(cp_statsbase)
registersymbol(cp_relics)
registersymbol(cp_skill_lv_1)
registersymbol(cp_skill_lv_2)
registersymbol(cp_skill_lv_3)
registersymbol(cp_skill_lv_4)
registersymbol(cp_skill_lv_5)

[DISABLE]
cp_progression_pointer_site:
  db 48 8B 0E 4C 8B C0
unregistersymbol(cp_skill_lv_5)
unregistersymbol(cp_skill_lv_4)
unregistersymbol(cp_skill_lv_3)
unregistersymbol(cp_skill_lv_2)
unregistersymbol(cp_skill_lv_1)
unregistersymbol(cp_relics)
unregistersymbol(cp_statsbase)
unregistersymbol(cp_streetcredlevel)
unregistersymbol(cp_level)
unregistersymbol(cp_perks)
unregistersymbol(cp_attributes)
unregistersymbol(cp_progression_pointer_site)
dealloc(cp_progression_pointer_mem)
