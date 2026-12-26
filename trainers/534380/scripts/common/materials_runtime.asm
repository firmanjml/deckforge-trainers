[ENABLE]
aobscanmodule(dl2_materials_runtime_site,gamedll_ph_x64_rwdi.dll,E8 ?? ?? ?? ?? 84 C0 74 ?? FF ?? FF ?? EB ?? 03 5E 10 FF ?? EB ?? ?? 8D ?? 24 ?? E8 ?? ?? ?? ?? ?? ?? ?? E8)
assert(dl2_materials_runtime_site,E8 ?? ?? ?? ??)
alloc(dl2_materials_runtime_mem,4096,dl2_materials_runtime_site)
label(dl2_materials_runtime_item_1)
label(dl2_materials_runtime_item_2)
label(dl2_materials_runtime_item_3)
label(dl2_materials_runtime_item_4)
label(dl2_materials_runtime_plant)
label(dl2_materials_runtime_quantity)
label(dl2_materials_runtime_tokens)
label(dl2_materials_runtime_write)
label(dl2_materials_runtime_done)
label(dl2_materials_runtime_skip)
label(dl2_materials_runtime_materials)
label(dl2_materials_runtime_watcher)
label(dl2_materials_runtime_harper)
label(dl2_materials_runtime_hunter)
label(dl2_materials_runtime_mutation)
label(dl2_materials_runtime_saved)
label(dl2_materials_runtime_return)

dl2_materials_runtime_mem:
movsxd r11,dword ptr [dl2_materials_runtime_saved+1]
  mov r10,dl2_materials_runtime_site+5
  add r11,r10
  call r11
  test al,al
  jne dl2_materials_runtime_skip
  push rbx
  push rcx
  push rdx
  mov edx,[dl2_materials_runtime_materials]
  or edx,[dl2_materials_runtime_watcher]
  or edx,[dl2_materials_runtime_harper]
  or edx,[dl2_materials_runtime_hunter]
  or edx,[dl2_materials_runtime_mutation]
  test edx,edx
  je dl2_materials_runtime_done
  mov rcx,[rsi+0x48]
  test rcx,rcx
  je dl2_materials_runtime_done
  mov rcx,[rcx+8]
  mov rdx,0x1FFFFFFFFFFFFFFF
  and rcx,rdx
  test rcx,rcx
  je dl2_materials_runtime_done
  mov edx,[dl2_materials_runtime_watcher]
  cmp edx,0
  jle dl2_materials_runtime_item_1
  mov rbx,0x6F435F6E656B6F54
  cmp [rcx],rbx
  jne dl2_materials_runtime_item_1
  mov rbx,0x6F697373694D706F
  cmp [rcx+0x8],rbx
  jne dl2_materials_runtime_item_1
  cmp byte ptr [rcx+0x10],0x6E
  jne dl2_materials_runtime_item_1
  mov dword ptr [dl2_materials_runtime_watcher],0
  jmp dl2_materials_runtime_tokens
dl2_materials_runtime_item_1:
  mov edx,[dl2_materials_runtime_harper]
  cmp edx,0
  jle dl2_materials_runtime_item_2
  mov rbx,0x694E5F6E656B6F54
  cmp [rcx],rbx
  jne dl2_materials_runtime_item_2
  mov rbx,0x656E6E7572746867
  cmp [rcx+0x8],rbx
  jne dl2_materials_runtime_item_2
  cmp dword ptr [rcx+0x10],0x6B6F5472
  jne dl2_materials_runtime_item_2
  cmp word ptr [rcx+0x14],0x6E65
  jne dl2_materials_runtime_item_2
  mov dword ptr [dl2_materials_runtime_harper],0
  jmp dl2_materials_runtime_tokens
dl2_materials_runtime_item_2:
  mov edx,[dl2_materials_runtime_hunter]
  cmp edx,0
  jle dl2_materials_runtime_item_3
  mov rbx,0x75485F6E656B6F54
  cmp [rcx],rbx
  jne dl2_materials_runtime_item_3
  mov rbx,0x6B6F54737265746E
  cmp [rcx+0x8],rbx
  jne dl2_materials_runtime_item_3
  cmp word ptr [rcx+0x10],0x6E65
  jne dl2_materials_runtime_item_3
  mov dword ptr [dl2_materials_runtime_hunter],0
  jmp dl2_materials_runtime_tokens
dl2_materials_runtime_item_3:
  mov edx,[dl2_materials_runtime_mutation]
  cmp edx,0
  jle dl2_materials_runtime_item_4
  mov rbx,0x754D5F6E656B6F54
  cmp [rcx],rbx
  jne dl2_materials_runtime_item_4
  mov rbx,0x61536E6F69746174
  cmp [rcx+0x8],rbx
  jne dl2_materials_runtime_item_4
  cmp dword ptr [rcx+0x10],0x656C706D
  jne dl2_materials_runtime_item_4
  cmp byte ptr [rcx+0x14],0x73
  jne dl2_materials_runtime_item_4
  mov dword ptr [dl2_materials_runtime_mutation],0
  jmp dl2_materials_runtime_tokens
dl2_materials_runtime_item_4:
  cmp dword ptr [dl2_materials_runtime_materials],1
  jne dl2_materials_runtime_done
  cmp dword ptr [rcx],0x66617243
  jne dl2_materials_runtime_plant
  cmp word ptr [rcx+4],0x5F74
  je dl2_materials_runtime_quantity
dl2_materials_runtime_plant:
  cmp dword ptr [rcx],0x6E616C50
  jne dl2_materials_runtime_done
  cmp word ptr [rcx+4],0x5F74
  jne dl2_materials_runtime_done
dl2_materials_runtime_quantity:
  mov edx,#90
  cmp dword ptr [rsi+0x10],#99
  jle dl2_materials_runtime_write
  mov edx,#900
  jmp dl2_materials_runtime_write
dl2_materials_runtime_tokens:
  cmp edx,0
  jle dl2_materials_runtime_done
  cmp edx,#99999
  jle dl2_materials_runtime_write
  mov edx,#99999
dl2_materials_runtime_write:
  mov [rsi+0x10],edx
dl2_materials_runtime_done:
  pop rdx
  pop rcx
  pop rbx
dl2_materials_runtime_skip:
  jmp dl2_materials_runtime_return

align 8
dl2_materials_runtime_materials:
  dd 0
dl2_materials_runtime_watcher:
  dd 0
dl2_materials_runtime_harper:
  dd 0
dl2_materials_runtime_hunter:
  dd 0
dl2_materials_runtime_mutation:
  dd 0
dl2_materials_runtime_saved:
  readmem(dl2_materials_runtime_site,5)

dl2_materials_runtime_site:
  jmp dl2_materials_runtime_mem
dl2_materials_runtime_return:

registersymbol(dl2_materials_runtime_site)
registersymbol(dl2_materials_runtime_saved)
registersymbol(dl2_materials_runtime_materials)
registersymbol(dl2_materials_runtime_watcher)
registersymbol(dl2_materials_runtime_harper)
registersymbol(dl2_materials_runtime_hunter)
registersymbol(dl2_materials_runtime_mutation)

[DISABLE]
dl2_materials_runtime_site:
  readmem(dl2_materials_runtime_saved,5)
unregistersymbol(dl2_materials_runtime_mutation)
unregistersymbol(dl2_materials_runtime_hunter)
unregistersymbol(dl2_materials_runtime_harper)
unregistersymbol(dl2_materials_runtime_watcher)
unregistersymbol(dl2_materials_runtime_materials)
unregistersymbol(dl2_materials_runtime_saved)
unregistersymbol(dl2_materials_runtime_site)
dealloc(dl2_materials_runtime_mem)
