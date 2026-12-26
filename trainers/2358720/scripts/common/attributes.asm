[ENABLE]
aobscanmodule(bmw_attributes_site,b1-Win64-Shipping.exe,FF 50 ?? F3 0F 11 45 ?? F3 0F 10 ?? ?? 0F 57 ?? ?? 0F 2F ?? 0F 82 ?? ?? 00 00 E9 ?? ?? ?? ?? 48 8B 86 ?? ?? 00 00)
assert(bmw_attributes_site,FF 50 ?? F3 0F 11 45 ??)
alloc(bmw_attributes_mem,0x1000,bmw_attributes_site)
label(bmw_attributes_return)
label(bmw_attributes_saved)
label(bmw_player_actor)
label(bmw_player_read_pending)
label(bmw_player_read_index)
label(bmw_player_attributes)
label(bmw_stamina_change)
label(bmw_stamina_limit)
label(bmw_attribute_updates)
label(bmw_infinite_health)
label(bmw_infinite_mana)
label(bmw_infinite_stamina)
label(bmw_infinite_gourd)
label(bmw_infinite_focus)
label(bmw_infinite_spirit)
label(bmw_infinite_vessel)
label(bmw_transform_cooldown)
label(bmw_transform_duration)
label(bmw_max_critical_chance)
label(bmw_max_poise)
label(bmw_prevent_negative_status)
label(bmw_super_damage)
label(bmw_spell_cooldown)
label(bmw_stamina_consumption)
label(bmw_damage_multiplier)
label(bmw_defense_multiplier)
label(bmw_will_multiplier)
label(bmw_exp_multiplier)
label(bmw_edit_max_health)
label(bmw_edit_max_mana)
label(bmw_edit_max_stamina)
label(bmw_edit_attack)
label(bmw_edit_defense)
label(bmw_edit_stamina_recovery)
label(bmw_edit_critical_chance)
label(bmw_edit_critical_damage)
label(bmw_edit_damage_bonus)
label(bmw_edit_damage_reduction)
label(bmw_edit_chill)
label(bmw_edit_burn)
label(bmw_edit_poison)
label(bmw_edit_shock)

bmw_attributes_mem:
  push rbx
  mov rbx,[rsi+0x10]
  mov [bmw_player_actor],rbx
  pop rbx
  mov [bmw_player_read_index],edx
  mov dword ptr [bmw_player_read_pending],1
  readmem(bmw_attributes_site,8)
  mov dword ptr [bmw_player_read_pending],0
  jmp bmw_attributes_return

bmw_attributes_saved:
  readmem(bmw_attributes_site,8)

align 0x10
bmw_player_actor:
  dq 0

bmw_player_read_pending:
  dd 0

bmw_player_read_index:
  dd 0

bmw_player_attributes:
  dq 0

bmw_stamina_change:
  dd 0xBF800000

bmw_stamina_limit:
  dd 0

bmw_attribute_updates:
  dd 0xFFFFFFFF,0xFFFFFFFF,0xFFFFFFFF,0xFFFFFFFF,0xFFFFFFFF,0xFFFFFFFF,0xFFFFFFFF,0xFFFFFFFF,0xFFFFFFFF

bmw_infinite_health:
  dd 0

bmw_infinite_mana:
  dd 0

bmw_infinite_stamina:
  dd 0

bmw_infinite_gourd:
  dd 0

bmw_infinite_focus:
  dd 0

bmw_infinite_spirit:
  dd 0

bmw_infinite_vessel:
  dd 0

bmw_transform_cooldown:
  dd 0

bmw_transform_duration:
  dd 0

bmw_max_critical_chance:
  dd 0

bmw_max_poise:
  dd 0

bmw_prevent_negative_status:
  dd 0

bmw_super_damage:
  dd 0

bmw_spell_cooldown:
  dd 0

bmw_stamina_consumption:
  dd 0

bmw_damage_multiplier:
  dd 0

bmw_defense_multiplier:
  dd 0

bmw_will_multiplier:
  dd 0

bmw_exp_multiplier:
  dd 0

bmw_edit_max_health:
  dd 0

bmw_edit_max_mana:
  dd 0

bmw_edit_max_stamina:
  dd 0

bmw_edit_attack:
  dd 0

bmw_edit_defense:
  dd 0

bmw_edit_stamina_recovery:
  dd 0

bmw_edit_critical_chance:
  dd 0

bmw_edit_critical_damage:
  dd 0

bmw_edit_damage_bonus:
  dd 0

bmw_edit_damage_reduction:
  dd 0

bmw_edit_chill:
  dd 0

bmw_edit_burn:
  dd 0

bmw_edit_poison:
  dd 0

bmw_edit_shock:
  dd 0

bmw_attributes_site:
  jmp bmw_attributes_mem
  nop 0x3
bmw_attributes_return:

registersymbol(bmw_attributes_site)
registersymbol(bmw_attributes_saved)
registersymbol(bmw_player_actor)
registersymbol(bmw_player_read_pending)
registersymbol(bmw_player_read_index)
registersymbol(bmw_player_attributes)
registersymbol(bmw_stamina_change)
registersymbol(bmw_stamina_limit)
registersymbol(bmw_attribute_updates)
registersymbol(bmw_infinite_health)
registersymbol(bmw_infinite_mana)
registersymbol(bmw_infinite_stamina)
registersymbol(bmw_infinite_gourd)
registersymbol(bmw_infinite_focus)
registersymbol(bmw_infinite_spirit)
registersymbol(bmw_infinite_vessel)
registersymbol(bmw_transform_cooldown)
registersymbol(bmw_transform_duration)
registersymbol(bmw_max_critical_chance)
registersymbol(bmw_max_poise)
registersymbol(bmw_prevent_negative_status)
registersymbol(bmw_super_damage)
registersymbol(bmw_spell_cooldown)
registersymbol(bmw_stamina_consumption)
registersymbol(bmw_damage_multiplier)
registersymbol(bmw_defense_multiplier)
registersymbol(bmw_will_multiplier)
registersymbol(bmw_exp_multiplier)
registersymbol(bmw_edit_max_health)
registersymbol(bmw_edit_max_mana)
registersymbol(bmw_edit_max_stamina)
registersymbol(bmw_edit_attack)
registersymbol(bmw_edit_defense)
registersymbol(bmw_edit_stamina_recovery)
registersymbol(bmw_edit_critical_chance)
registersymbol(bmw_edit_critical_damage)
registersymbol(bmw_edit_damage_bonus)
registersymbol(bmw_edit_damage_reduction)
registersymbol(bmw_edit_chill)
registersymbol(bmw_edit_burn)
registersymbol(bmw_edit_poison)
registersymbol(bmw_edit_shock)

[DISABLE]
// The memory stays mapped: code of other components can still read it.
bmw_attributes_site:
  readmem(bmw_attributes_saved,8)

unregistersymbol(bmw_edit_shock)
unregistersymbol(bmw_edit_poison)
unregistersymbol(bmw_edit_burn)
unregistersymbol(bmw_edit_chill)
unregistersymbol(bmw_edit_damage_reduction)
unregistersymbol(bmw_edit_damage_bonus)
unregistersymbol(bmw_edit_critical_damage)
unregistersymbol(bmw_edit_critical_chance)
unregistersymbol(bmw_edit_stamina_recovery)
unregistersymbol(bmw_edit_defense)
unregistersymbol(bmw_edit_attack)
unregistersymbol(bmw_edit_max_stamina)
unregistersymbol(bmw_edit_max_mana)
unregistersymbol(bmw_edit_max_health)
unregistersymbol(bmw_exp_multiplier)
unregistersymbol(bmw_will_multiplier)
unregistersymbol(bmw_defense_multiplier)
unregistersymbol(bmw_damage_multiplier)
unregistersymbol(bmw_stamina_consumption)
unregistersymbol(bmw_spell_cooldown)
unregistersymbol(bmw_super_damage)
unregistersymbol(bmw_prevent_negative_status)
unregistersymbol(bmw_max_poise)
unregistersymbol(bmw_max_critical_chance)
unregistersymbol(bmw_transform_duration)
unregistersymbol(bmw_transform_cooldown)
unregistersymbol(bmw_infinite_vessel)
unregistersymbol(bmw_infinite_spirit)
unregistersymbol(bmw_infinite_focus)
unregistersymbol(bmw_infinite_gourd)
unregistersymbol(bmw_infinite_stamina)
unregistersymbol(bmw_infinite_mana)
unregistersymbol(bmw_infinite_health)
unregistersymbol(bmw_attribute_updates)
unregistersymbol(bmw_stamina_limit)
unregistersymbol(bmw_stamina_change)
unregistersymbol(bmw_player_attributes)
unregistersymbol(bmw_player_read_index)
unregistersymbol(bmw_player_read_pending)
unregistersymbol(bmw_player_actor)
unregistersymbol(bmw_attributes_saved)
unregistersymbol(bmw_attributes_site)
