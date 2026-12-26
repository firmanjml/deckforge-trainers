[ENABLE]
alloc(bmw_attribute_reader_mem,0x1000,bmw_attributes_site)
label(bmw_attribute_reader_entry)
label(bmw_attribute_reader_resume)
label(bmw_attribute_reader_saved)
label(bmw_attribute_reader_marker)
label(bmw_reader_player)
label(bmw_reader_step_1)
label(bmw_reader_step_2)
label(bmw_reader_step_3)
label(bmw_reader_step_4)
label(bmw_reader_step_5)
label(bmw_reader_step_6)
label(bmw_reader_step_7)
label(bmw_reader_step_8)
label(bmw_reader_step_9)
label(bmw_reader_step_11)
label(bmw_reader_step_12)
label(bmw_reader_step_13)
label(bmw_reader_step_14)
label(bmw_reader_step_15)
label(bmw_reader_step_16)
label(bmw_reader_step_10)
label(bmw_reader_step_17)
label(bmw_reader_step_18)
label(bmw_reader_step_19)
label(bmw_reader_step_20)
label(bmw_reader_step_21)
label(bmw_reader_step_22)
label(bmw_reader_step_23)
label(bmw_reader_step_24)
label(bmw_reader_step_25)
label(bmw_reader_step_26)
label(bmw_reader_step_27)
label(bmw_reader_step_28)
label(bmw_reader_step_29)
label(bmw_reader_step_30)
label(bmw_reader_step_31)
label(bmw_reader_step_32)
label(bmw_reader_step_33)
label(bmw_reader_step_34)
label(bmw_reader_step_35)
label(bmw_reader_step_36)
label(bmw_reader_step_37)
label(bmw_reader_step_38)
label(bmw_reader_damage)
label(bmw_reader_done)
label(bmw_reader_other)
label(bmw_one)
label(bmw_hundred)
label(bmw_ten_thousand)
label(bmw_maximum)
label(bmw_stamina_gap)

bmw_attribute_reader_mem:
bmw_attribute_reader_entry:
  // rax = attribute array, rcx = attribute index, values from +0x20
  cmp rax,[bmw_player_attributes]
  je bmw_reader_player
  cmp dword ptr [bmw_player_read_pending],1
  jne bmw_reader_other
  cmp [bmw_player_read_index],ecx
  jne bmw_reader_other
  mov dword ptr [bmw_player_read_pending],0
  mov [bmw_player_attributes],rax

bmw_reader_player:
  push rbx
  push rdx
  sub rsp,0x10
  movups [rsp],xmm1
  lea rbx,[rax+0x20]

  // Health
  cmp dword ptr [bmw_infinite_health],1
  jne bmw_reader_step_1
  mov dword ptr [rbx+0x25C],0x497423F0 // 999999.0

bmw_reader_step_1:
  // Mana
  cmp dword ptr [bmw_infinite_mana],1
  jne bmw_reader_step_2
  mov dword ptr [rbx+0x260],0x497423F0 // 999999.0

bmw_reader_step_2:
  // Gourd uses
  cmp dword ptr [bmw_infinite_gourd],1
  jne bmw_reader_step_3
  mov dword ptr [rbx+0x2E8],0x497423F0 // 999999.0

bmw_reader_step_3:
  // Stamina from the last stamina change
  cmp dword ptr [bmw_stamina_change],0
  jl bmw_reader_step_4
  mov edx,[bmw_stamina_change]
  mov [rbx+0x278],edx
  mov dword ptr [bmw_stamina_change],0xBF800000 // -1.0

bmw_reader_step_4:
  // Stamina
  cmp dword ptr [bmw_infinite_stamina],1
  jne bmw_reader_step_5
  mov edx,[rbx+0x20]
  mov [rbx+0x278],edx

bmw_reader_step_5:
  // Stamina stays just below the maximum, so the game keeps changing it
  movss xmm1,dword ptr [rbx+0x20]
  subss xmm1,dword ptr [bmw_stamina_gap]
  movss dword ptr [bmw_stamina_limit],xmm1
  comiss xmm1,dword ptr [rbx+0x278]
  jae bmw_reader_step_6
  movss dword ptr [rbx+0x278],xmm1

bmw_reader_step_6:
  // Focus
  cmp dword ptr [bmw_infinite_focus],1
  jne bmw_reader_step_7
  movss xmm1,dword ptr [rbx+0x9C]
  addss xmm1,dword ptr [bmw_one]
  movss dword ptr [rbx+0x2FC],xmm1

bmw_reader_step_7:
  // Spirit energy
  cmp dword ptr [bmw_infinite_spirit],1
  jne bmw_reader_step_8
  mov edx,[rbx+0x44]
  mov [rbx+0x328],edx

bmw_reader_step_8:
  // Vessel energy
  cmp dword ptr [bmw_infinite_vessel],1
  jne bmw_reader_step_9
  mov edx,[rbx+0x40]
  mov [rbx+0x324],edx

bmw_reader_step_9:
  // Negative status gauges
  cmp dword ptr [bmw_prevent_negative_status],1
  jne bmw_reader_step_10
  mov edx,0x3F000000 // 0.5
  cmp [rbx+0x2B4],edx
  jle bmw_reader_step_11
  mov [rbx+0x2B4],edx

bmw_reader_step_11:
  cmp [rbx+0x2B8],edx
  jle bmw_reader_step_12
  mov [rbx+0x2B8],edx

bmw_reader_step_12:
  cmp [rbx+0x2BC],edx
  jle bmw_reader_step_13
  mov [rbx+0x2BC],edx

bmw_reader_step_13:
  cmp [rbx+0x2C0],edx
  jle bmw_reader_step_14
  mov [rbx+0x2C0],edx

bmw_reader_step_14:
  cmp [rbx+0x300],edx
  jle bmw_reader_step_15
  mov [rbx+0x300],edx

bmw_reader_step_15:
  cmp [rbx+0x304],edx
  jle bmw_reader_step_16
  mov [rbx+0x304],edx

bmw_reader_step_16:
bmw_reader_step_10:
  // Attack
  mov edx,[bmw_edit_attack]
  test edx,edx
  jle bmw_reader_step_17
  mov [rbx+0x264],edx

bmw_reader_step_17:
  // Defense
  mov edx,[bmw_edit_defense]
  test edx,edx
  jle bmw_reader_step_18
  mov [rbx+0x268],edx

bmw_reader_step_18:
  // Stamina recovery
  mov edx,[bmw_edit_stamina_recovery]
  test edx,edx
  jle bmw_reader_step_19
  mov [rbx+0x27C],edx

bmw_reader_step_19:
  // Critical chance, stored in hundredths of a percent
  cmp dword ptr [bmw_edit_critical_chance],0
  jle bmw_reader_step_20
  movss xmm1,dword ptr [bmw_edit_critical_chance]
  mulss xmm1,dword ptr [bmw_hundred]
  movss dword ptr [rbx+0x284],xmm1

bmw_reader_step_20:
  // Critical damage, stored in hundredths of a percent
  cmp dword ptr [bmw_edit_critical_damage],0
  jle bmw_reader_step_21
  movss xmm1,dword ptr [bmw_edit_critical_damage]
  mulss xmm1,dword ptr [bmw_hundred]
  movss dword ptr [rbx+0x288],xmm1

bmw_reader_step_21:
  // Damage bonus, stored in hundredths of a percent
  cmp dword ptr [bmw_edit_damage_bonus],0
  jle bmw_reader_step_22
  movss xmm1,dword ptr [bmw_edit_damage_bonus]
  mulss xmm1,dword ptr [bmw_hundred]
  movss dword ptr [rbx+0x2A4],xmm1

bmw_reader_step_22:
  // Damage reduction, stored in hundredths of a percent
  cmp dword ptr [bmw_edit_damage_reduction],0
  jle bmw_reader_step_23
  movss xmm1,dword ptr [bmw_edit_damage_reduction]
  mulss xmm1,dword ptr [bmw_hundred]
  movss dword ptr [rbx+0x2A8],xmm1

bmw_reader_step_23:
  // Queue base max health
  mov edx,[bmw_edit_max_health]
  test edx,edx
  jle bmw_reader_step_24
  cmp [rbx+0x194],edx
  je bmw_reader_step_24
  mov [bmw_attribute_updates+0x8],edx

bmw_reader_step_24:
  // Queue base max mana
  mov edx,[bmw_edit_max_mana]
  test edx,edx
  jle bmw_reader_step_25
  cmp [rbx+0x198],edx
  je bmw_reader_step_25
  mov [bmw_attribute_updates+0xC],edx

bmw_reader_step_25:
  // Queue base max stamina
  mov edx,[bmw_edit_max_stamina]
  test edx,edx
  jle bmw_reader_step_26
  cmp [rbx+0x1B0],edx
  je bmw_reader_step_26
  mov [bmw_attribute_updates+0x10],edx

bmw_reader_step_26:
  // Queue base chill resistance
  mov edx,[bmw_edit_chill]
  test edx,edx
  jle bmw_reader_step_27
  cmp [rbx+0x210],edx
  je bmw_reader_step_27
  mov [bmw_attribute_updates+0x14],edx

bmw_reader_step_27:
  // Queue base burn resistance
  mov edx,[bmw_edit_burn]
  test edx,edx
  jle bmw_reader_step_28
  cmp [rbx+0x214],edx
  je bmw_reader_step_28
  mov [bmw_attribute_updates+0x18],edx

bmw_reader_step_28:
  // Queue base poison resistance
  mov edx,[bmw_edit_poison]
  test edx,edx
  jle bmw_reader_step_29
  cmp [rbx+0x218],edx
  je bmw_reader_step_29
  mov [bmw_attribute_updates+0x1C],edx

bmw_reader_step_29:
  // Queue base shock resistance
  mov edx,[bmw_edit_shock]
  test edx,edx
  jle bmw_reader_step_30
  cmp [rbx+0x21C],edx
  je bmw_reader_step_30
  mov [bmw_attribute_updates+0x20],edx

bmw_reader_step_30:
  // Queue will bonus
  movss xmm1,dword ptr [bmw_will_multiplier]
  comiss xmm1,dword ptr [bmw_one]
  jb bmw_reader_step_31
  subss xmm1,dword ptr [bmw_one]
  mulss xmm1,dword ptr [bmw_ten_thousand]
  ucomiss xmm1,dword ptr [rbx+0x31C]
  je bmw_reader_step_31
  movss dword ptr [bmw_attribute_updates+0x0],xmm1

bmw_reader_step_31:
  // Queue exp bonus
  movss xmm1,dword ptr [bmw_exp_multiplier]
  comiss xmm1,dword ptr [bmw_one]
  jb bmw_reader_step_32
  subss xmm1,dword ptr [bmw_one]
  mulss xmm1,dword ptr [bmw_ten_thousand]
  ucomiss xmm1,dword ptr [rbx+0x318]
  je bmw_reader_step_32
  movss dword ptr [bmw_attribute_updates+0x4],xmm1

bmw_reader_step_32:
  // Values that change only while they are read
  movss xmm0,dword ptr [rbx+rcx*4]

  // Transform recovery
  cmp ecx,0xE
  jne bmw_reader_step_33
  cmp dword ptr [bmw_transform_cooldown],1
  jne bmw_reader_done
  movss xmm0,dword ptr [bmw_ten_thousand]
  jmp bmw_reader_done

bmw_reader_step_33:
  // Transform drain
  cmp ecx,0xD
  jne bmw_reader_step_34
  cmp dword ptr [bmw_transform_duration],1
  jne bmw_reader_done
  movss xmm1,dword ptr [rbx+0x2C]
  subss xmm1,dword ptr [bmw_one]
  movss dword ptr [rbx+0x2F0],xmm1
  jmp bmw_reader_done

bmw_reader_step_34:
  // Stamina cost
  cmp ecx,0xC8
  jne bmw_reader_step_35
  cmp dword ptr [bmw_stamina_consumption],0
  jle bmw_reader_done
  movss xmm0,dword ptr [bmw_stamina_consumption]
  jmp bmw_reader_done

bmw_reader_step_35:
  // Critical chance
  cmp ecx,0xA1
  jne bmw_reader_step_36
  cmp dword ptr [bmw_max_critical_chance],1
  jne bmw_reader_done
  movss xmm0,dword ptr [bmw_maximum]
  jmp bmw_reader_done

bmw_reader_step_36:
  // Tenacity
  cmp ecx,0xA4
  jne bmw_reader_step_37
  cmp dword ptr [bmw_max_poise],1
  jne bmw_reader_done
  movss xmm0,dword ptr [bmw_maximum]
  jmp bmw_reader_done

bmw_reader_step_37:
  // Damage reduction
  cmp ecx,0xAA
  jne bmw_reader_step_38
  cmp dword ptr [bmw_defense_multiplier],0
  jle bmw_reader_done
  movss xmm1,dword ptr [bmw_one]
  divss xmm1,dword ptr [bmw_defense_multiplier]
  movss xmm0,dword ptr [bmw_one]
  subss xmm0,xmm1
  mulss xmm0,dword ptr [bmw_ten_thousand]
  jmp bmw_reader_done

bmw_reader_step_38:
  // Damage bonus
  cmp ecx,0xA9
  jne bmw_reader_done
  cmp dword ptr [bmw_super_damage],1
  jne bmw_reader_damage
  movss xmm0,dword ptr [bmw_maximum]
  jmp bmw_reader_done

bmw_reader_damage:
  cmp dword ptr [bmw_damage_multiplier],0
  jle bmw_reader_done
  movss xmm0,dword ptr [bmw_damage_multiplier]
  subss xmm0,dword ptr [bmw_one]
  mulss xmm0,dword ptr [bmw_ten_thousand]

bmw_reader_done:
  movups xmm1,[rsp]
  add rsp,0x10
  pop rdx
  pop rbx
  lea rax,[rax+rcx*4+0x20]
  jmp qword ptr [bmw_attribute_reader_resume]

bmw_reader_other:
  lea rax,[rax+rcx*4+0x20]
  movss xmm0,dword ptr [rax]
  jmp qword ptr [bmw_attribute_reader_resume]

align 0x10
bmw_attribute_reader_resume:
  dq 0

bmw_attribute_reader_saved:
  dq 0,0

bmw_attribute_reader_marker:
  db 44 46 D0 F1

bmw_one:
  dd 0x3F800000

bmw_hundred:
  dd 0x42C80000

bmw_ten_thousand:
  dd 0x461C4000

bmw_maximum:
  dd 0x4B18961C

bmw_stamina_gap:
  dd 0x3DCCCCCD

registersymbol(bmw_attribute_reader_entry)
registersymbol(bmw_attribute_reader_resume)
registersymbol(bmw_attribute_reader_saved)
registersymbol(bmw_attribute_reader_marker)

[DISABLE]
// Finds the jump that detour.lua wrote and puts the original code back.
aobscanmodule(bmw_attribute_reader_site,b1-Win64-Shipping.exe,E9 ?? ?? ?? ?? 44 46 D0 F1)
bmw_attribute_reader_site:
  readmem(bmw_attribute_reader_saved,16)

unregistersymbol(bmw_attribute_reader_marker)
unregistersymbol(bmw_attribute_reader_saved)
unregistersymbol(bmw_attribute_reader_resume)
unregistersymbol(bmw_attribute_reader_entry)
dealloc(bmw_attribute_reader_mem)
