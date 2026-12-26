[ENABLE]
aobscanmodule(cd_save_item_scan,CrimsonDesert.exe,7F ?? ?? 8B ?? ?? 3B ?? 0F 84 ?? ?? 00 00 0F B7 ?? 08 ?? FF FF 00 00 ?? 3B ?? 0F 84 ?? ?? 00 00 48 83 7E 10 00 0F 8E ?? ?? 00 00)
aobscanregion(cd_save_item_site,cd_save_item_scan+0x20,cd_save_item_scan+0x24,48 83 7E 10 00)
assert(cd_save_item_site,48 83 7E 10 00)
alloc(cd_save_item_mem,0x1000,cd_save_item_site)
label(cd_save_item_next)
label(cd_save_item_skip)
label(cd_save_item_apply)
label(cd_save_item_code)
label(cd_save_item_end)
label(cd_save_item_return)
label(cd_save_item_saved)
label(cd_highlighted_type)
label(cd_selected_item)
label(cd_item_edits)
aobscanmodule(cd_highlight_scan,CrimsonDesert.exe,7E ?? 41 0F B7 BD ?? ?? 00 00 89 ?? 24)
aobscanregion(cd_highlight_site,cd_highlight_scan+0x2,cd_highlight_scan+0x9,41 0F B7 BD ?? ?? 00 00)
assert(cd_highlight_site,41 0F B7 BD ?? ?? 00 00)
alloc(cd_highlight_mem,0x1000,cd_highlight_site)
label(cd_highlight_return)
label(cd_highlight_saved)
aobscanmodule(cd_item_list_scan,CrimsonDesert.exe,44 0F B7 ?? 08 66 ?? 3B ?? 74 ?? 48 83 7B 10 00 7E ?? ?? 8B ?? 28 ?? 85)
aobscanregion(cd_item_list_site,cd_item_list_scan+0xB,cd_item_list_scan+0xF,48 83 7B 10 00)
assert(cd_item_list_site,48 83 7B 10 00)
alloc(cd_item_list_mem,0x1000,cd_item_list_site)
label(cd_item_list_code)
label(cd_item_list_return)
label(cd_item_list_saved)

cd_save_item_mem:
  cmp qword ptr [rsi+0x10],0
  jle cd_save_item_end
  push rax
  push rcx
  push rdx
  mov rax,cd_item_edits
  mov edx,[rsi+8]
  mov ecx,0x10

cd_save_item_next:
  cmp [rax],edx
  jne cd_save_item_skip
  cmp dword ptr [rax+4],0
  jg cd_save_item_apply

cd_save_item_skip:
  add rax,8
  dec ecx
  jne cd_save_item_next
  jmp cd_save_item_code

cd_save_item_apply:
  mov ecx,[rax+4]
  mov qword ptr [rax],0
  mov [rsi+0x10],rcx

cd_save_item_code:
  pop rdx
  pop rcx
  pop rax

cd_save_item_end:
  readmem(cd_save_item_site,5)
  jmp cd_save_item_return

cd_save_item_saved:
  readmem(cd_save_item_site,5)

align 0x10
cd_highlighted_type:
  dd 0

cd_selected_item:
  dd 0

cd_item_edits:
  dd 0 0 0 0
  dd 0 0 0 0
  dd 0 0 0 0
  dd 0 0 0 0
  dd 0 0 0 0
  dd 0 0 0 0
  dd 0 0 0 0
  dd 0 0 0 0


cd_highlight_mem:
  readmem(cd_highlight_site,8)
  mov [cd_highlighted_type],edi
  jmp cd_highlight_return

cd_highlight_saved:
  readmem(cd_highlight_site,8)


cd_item_list_mem:
  push rdx
  mov edx,[cd_highlighted_type]
  mov dword ptr [cd_highlighted_type],0
  test edx,edx
  je cd_item_list_code
  cmp [rbx+8],dx
  jne cd_item_list_code
  mov edx,[rbx+8]
  mov [cd_selected_item],edx

cd_item_list_code:
  pop rdx
  readmem(cd_item_list_site,5)
  jmp cd_item_list_return

cd_item_list_saved:
  readmem(cd_item_list_site,5)

cd_save_item_site:
  jmp cd_save_item_mem
cd_save_item_return:

cd_highlight_site:
  jmp cd_highlight_mem
  nop 0x3
cd_highlight_return:

cd_item_list_site:
  jmp cd_item_list_mem
cd_item_list_return:

registersymbol(cd_save_item_site)
registersymbol(cd_save_item_saved)
registersymbol(cd_highlighted_type)
registersymbol(cd_selected_item)
registersymbol(cd_item_edits)
registersymbol(cd_highlight_site)
registersymbol(cd_highlight_saved)
registersymbol(cd_item_list_site)
registersymbol(cd_item_list_saved)

[DISABLE]
cd_save_item_site:
  readmem(cd_save_item_saved,5)

cd_highlight_site:
  readmem(cd_highlight_saved,8)

cd_item_list_site:
  readmem(cd_item_list_saved,5)

unregistersymbol(cd_item_edits)
unregistersymbol(cd_selected_item)
unregistersymbol(cd_highlighted_type)
unregistersymbol(cd_save_item_saved)
unregistersymbol(cd_save_item_site)
unregistersymbol(cd_highlight_saved)
unregistersymbol(cd_highlight_site)
unregistersymbol(cd_item_list_saved)
unregistersymbol(cd_item_list_site)
dealloc(cd_save_item_mem)
dealloc(cd_highlight_mem)
dealloc(cd_item_list_mem)
