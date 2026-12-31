band_name_logo_controller = 0
band_name_logo_current_name = none
store_bnl_respond_to_signin_changed = 0
store_bnl_respond_to_signin_changed_all_players = 0
store_bnl_respond_to_signin_changed_func = none
max_band_name_size = 20

script ui_init_band_name_logo controller = ($primary_controller)
	init_band_logo controller = <controller> no_wait
	change \{ui_band_name_logo_current_mode = main}
	change \{band_name_logo_current_name = none}
endscript
ui_band_name_logo_current_mode = main

script ui_create_band_name_logo controller = ($primary_controller)
	SpawnScriptLater ui_create_band_name_logo_spawned params = {<...>}
endscript

script ui_create_band_name_logo_spawned 
	cas_update_band_logo \{no_wait}
	Wait \{2
		gameframes}
	destroy_loading_screen
	change band_name_logo_controller = <controller>
	change menu_over_ride_exclusive_device = <controller>
	fadetoblack \{off
		no_wait}
	change store_bnl_respond_to_signin_changed = ($respond_to_signin_changed)
	change store_bnl_respond_to_signin_changed_all_players = ($respond_to_signin_changed_all_players)
	change store_bnl_respond_to_signin_changed_func = ($respond_to_signin_changed_func)
	change \{respond_to_signin_changed = 0}
	change \{respond_to_signin_changed_all_players = 0}
	change \{respond_to_signin_changed_func = ui_band_name_logo_signin_changed}
	if NOT ScreenElementExists \{id = BandInterface}
		name_a = qs(0xb6b0f474)
		name_b = qs(0x47055a28)
		name_c = qs(0x1764900a)
		name_d = qs(0x04edf8a4)
		name_e = qs(0x3e9520ee)
		name_f = qs(0x3a480869)
		name_g = qs(0x008f62e9)
		name_h = qs(0xd03060d4)
		name_i = qs(0xc5893874)
		name_j = qs(0x53da127b)
		random_name_tip = Random (@ <name_a> @ <name_b> @ <name_c> @ <name_d> @ <name_e> @ <name_f> @ <name_g> @ <name_h> @ <name_i> @ <name_j> )
		CreateScreenElement {
			parent = root_window
			id = BandInterface
			type = DescInterface
			desc = 'band_name'
			exclusive_device = ($band_name_logo_controller)
			just = [
				1.0
				0.62
			]
			z_priority = -20
			tags = {
				mode = main
				text_case = upper
				letter_index = 0
				upper_characters = qs("\LABCDEFGHIJKLMNOPQRSTUVWXYZ")
				lower_characters = qs("\Labcdefghijklmnopqrstuvwxyz")
				number_characters = qs("\L0123456789")
				misc_characters = qs("\L .,-!?:'+/^®()*@`¡¢£¤¥¦§¨©ª«¬{_#$%&=")
				foreign_characters = qs("\LßÄÀÁÉÈÊÌÍÎÖÓÒÜÚÙàáâäêèéëíìîïóôòöúùûüçœŒñÑ€Ç¿")
				from_boot = <from_boot>
				from_save = <from_save>
				event_params = <event_params>
				random_name_tip = <random_name_tip>
			}
		}
		CreateScreenElement {
			type = SpriteElement
			parent = <id>
			texture = ($CAS_Band_Logo_Details.textureasset)
			just = [left center]
			rgba = [255 255 255 250]
			pos = (465.0, 245.0)
			dims = (350.0, 350.0)
			z_priority = 5
		}
	endif
	if NOT (($band_name_logo_current_name) = none)
		BandInterface :SE_SetProps band_name_text = ($band_name_logo_current_name)
	elseif current_band_has_band_name controller = ($band_name_logo_controller)
		get_savegame_from_controller controller = ($band_name_logo_controller)
		get_current_band_info
		GetGlobalTags savegame = <savegame> <band_info>
		BandInterface :SE_SetProps band_name_text = <name> band_name_font = <font>
		change band_name_logo_current_name = <name>
	elseif ((GotParam from_boot) || (GotParam from_save))
		ui_band_name_logo_random_name \{no_sound}
		randomize_band_logo
	endif
	if NOT ((GotParam from_boot) || (GotParam from_save))
		BandInterface :SE_SetProps band_name_info_text = <random_name_tip>
	endif
	AssignAlias \{id = BandInterface
		alias = band_name_menu}
	if GotParam \{from_boot}
		ui_band_name_logo_mode \{from_boot}
	else
		ui_band_name_logo_mode
	endif
	LaunchEvent \{type = focus
		target = BandInterface}
	if GotParam \{skip_destroy}
		ui_event_remove_params \{param = skip_destroy}
	endif
	BandInterface :SE_SetProps \{pos = (640.0, 360.0)}
	if IsLoggedIn
		clean_up_user_control_helpers
		add_user_control_helper \{text = qs("ACCEPT")
			button = green
			z = 100000}
		create_disconnect_warning_popup
		add_logo_helper_pills from_boot = <from_boot>
	endif
endscript

script ui_band_name_logo_signin_changed controller = ($primary_controller)
	printf \{qs("\Lui_band_name_logo_signin_changed")}
	if (($primary_controller = <controller>) ||
			($band_name_logo_controller = <controller>))
		handle_signin_changed
		return
	endif
	RemoveContentFiles playerid = <controller>
	reset_globaltags savegame = <controller>
	cheat_turnoffalllocked
endscript

script ui_destroy_band_name_logo 
	clean_up_user_control_helpers
	if NOT GotParam \{skip_destroy}
		if ScreenElementExists \{id = BandInterface}
			BandInterface :GetTags
			DestroyScreenElement \{id = BandInterface}
		endif
	else
		ui_event_remove_params \{param = skip_destroy}
	endif
endscript

script ui_deinit_band_name_logo 
	change \{cas_override_object = none}
	BandLogoObject :SwitchOffAtomic \{CAS_Band_Logo}
	cas_free_resources \{no_bink
		no_loading_screen
		band_logo
		no_fix_camera}
	change \{menu_over_ride_exclusive_device = -1}
	change \{band_name_logo_current_name = none}
	if ScreenElementExists \{id = BandInterface}
		DestroyScreenElement \{id = BandInterface}
	endif
endscript

script ui_band_name_logo_save 
	BandInterface :SE_GetProps
	BandInterface :GetTags
	change ui_band_name_logo_current_mode = <mode>
	get_current_band_info
	bandname_id = <band_info>
	GetTrueStartTime
	FormatText checksumname = band_unique_id 'band_info_%d' d = <StartTime>
	get_savegame_from_controller controller = ($band_name_logo_controller)
	SetGlobalTags savegame = <savegame> <bandname_id> params = {name = <band_name_text> band_unique_id = <band_unique_id> font = <band_name_font>}
	agora_update band_id = <band_unique_id> name = <band_name_text> new_band
	cap = $edit_graphic_layer_infos
	if GotParam \{cap}
		get_current_band_info
		LockGlobalTags \{off}
		SetGlobalTags savegame = <savegame> <band_info> params = {band_logo = <cap>}
		LockGlobalTags
	endif
endscript

script ui_band_name_logo_continue 
	BandInterface :GetTags
	ui_band_name_logo_save
	SoundEvent \{event = Enter_Band_Name_Finish}
	change respond_to_signin_changed = ($store_bnl_respond_to_signin_changed)
	change respond_to_signin_changed_all_players = ($store_bnl_respond_to_signin_changed_all_players)
	change respond_to_signin_changed_func = ($store_bnl_respond_to_signin_changed_func)
	if ((GotParam from_boot) || (GotParam from_save))
		clean_up_user_control_helpers
		add_user_control_helper \{text = qs("ACCEPT")
			button = green
			z = 100000}
		create_wifi_warning_popup
		add_logo_helper_pills from_boot = <from_boot>
	endif
	if GotParam \{from_boot}
		UnPauseGame
		printf \{'ui_band_name_logo_continue - ui_event_wait_for_safe'}
		ui_event_wait_for_safe
		fadetoblack \{on
			z_priority = 0
			alpha = 1.0}
	endif
	if ((GotParam from_boot) || (GotParam from_save))
		ui_memcard_autosave_replace event = menu_replace state = uistate_boot_download_scan data = {event_params = <event_params> savegame = <device_num> controller = <device_num>}
	else
		data = {controller = <device_num>}
		if GotParam \{event_params}
			if StructureContains Structure = <event_params> data
				data = {(<event_params>.data) savegame = <device_num> controller = <device_num>}
			endif
		endif
		create_loading_screen \{keep_menu_music}
		ui_memcard_autosave_replace <event_params> data = {<data> all_active_players = 1}
	endif
endscript

script create_disconnect_warning_popup 
	create_new_generic_popup \{popup_type = yes_no_menu
		title = qs("Error")
		text = qs(0xf2366899)
		yes_func = edit_band_name_online_confirmation
		yes_func_params = {
			logoff
		}
		no_func = edit_band_name_online_confirmation
		no_func_params = {
			go_back
		}}
	begin
	is_generic_popup_open
	if (<open> = 0)
		return
	endif
	Wait \{1
		gameframe}
	repeat
endscript

script create_wifi_warning_popup 
	title = qs(0x4b6c0474)
	text = qs(0x66c42da1)
	create_new_generic_popup {
		popup_type = ok_menu
		title = <title>
		text = <text>
		ok_func = destroy_generic_popup
	}
	begin
	is_generic_popup_open
	if (<open> = 0)
		return
	endif
	Wait \{1
		gameframe}
	repeat
endscript

script add_logo_helper_pills 
	clean_up_user_control_helpers
	add_user_control_helper \{text = qs("ACCEPT")
		button = green
		z = 100000}
	if NOT GotParam \{from_boot}
		add_user_control_helper \{text = qs("CANCEL")
			button = red
			z = 100000}
	endif
	add_user_control_helper \{text = qs(0x9c716cee)
		button = Yellow
		z = 100000}
	add_user_control_helper \{text = qs(0x710c020d)
		button = Blue
		z = 100000}
	add_user_control_helper \{text = qs(0xdeba8f2b)
		button = Orange
		z = 100000}
endscript

script ui_band_name_logo_edit 
	RequireParams \{[
			savegame
		]
		all}
	if ScreenElementExists \{id = BandInterface}
		BandInterface :SE_SetProps \{pos = {
				relative
				(250.0, 0.0)
			}
			time = 0.2}
	endif
	create_loading_screen \{keep_menu_music
		heap = heap_song}
	Wait \{10
		gameframes}
	generic_event_choose data = {state = UIstate_cap_main text = qs("Edit Band Logo") part = CAS_Band_Logo num_icons = 0 savegame = <savegame> from_band_name_logo = 1}
	set_home_button_notallowed
endscript

script ui_band_name_logo_mode \{mode = main}
	SetSpawnInstanceLimits \{max = 1
		management = ignore_spawn_request}
	change \{rich_presence_context = presence_band_logo_edit_and_instrument_edit}
	if GotParam \{check_name}
		BandInterface :SE_GetProps
		if NOT ui_band_name_is_valid text = <band_name_text>
			SoundEvent \{event = Menu_Warning_SFX}
			BandInterface :obj_spawnscript \{ui_band_name_logo_warning}
			return
		endif
	endif
	if GotParam \{From_Logo}
		SoundEvent \{event = Box_Check_SFX}
	elseif GotParam \{From_Name}
		SoundEvent \{event = Box_Check_SFX}
	endif
	clean_up_user_control_helpers
	if NOT ($ui_band_name_logo_current_mode = main)
		mode = $ui_band_name_logo_current_mode
		change \{ui_band_name_logo_current_mode = main}
	endif
	BandInterface :SetTags mode = <mode>
	BandInterface :GetTags
	BandInterface :SE_SetProps \{event_handlers = [
		]
		replace_handlers}
	switch (<mode>)
		case main
		get_savegame_from_controller controller = ($band_name_logo_controller)
		event_handlers = [
			{pad_choose ui_band_name_logo_continue}
			{pad_option2 ui_band_name_logo_mode params = {mode = name}}
			{pad_option ui_band_name_logo_edit params = {savegame = <savegame>}}
			{pad_r1 ui_band_name_logo_random_name}
		]
		if BandInterface :Desc_ResolveAlias \{name = alias_cursor}
			<resolved_id> :SE_SetProps text = qs("") alpha = 0.0
			KillSpawnedScript \{name = ui_band_name_logo_blink_cursor}
		endif
		if BandInterface :Desc_ResolveAlias \{name = alias_band_name_letter}
			<resolved_id> :SE_SetProps alpha = 0.25
		endif
		add_logo_helper_pills from_boot = <from_boot>
		if NOT GotParam \{from_boot}
			event_handlers = [
				{pad_back ui_band_name_logo_back}
				{pad_choose ui_band_name_logo_continue}
				{pad_option2 ui_band_name_logo_mode params = {mode = name}}
				{pad_option ui_band_name_logo_edit params = {savegame = <savegame>}}
				{pad_l1 ui_band_name_logo_random_name}
			]
		else
			event_handlers = [
				{pad_choose ui_band_name_logo_continue}
				{pad_option2 ui_band_name_logo_mode params = {mode = name}}
				{pad_option ui_band_name_logo_edit params = {savegame = <savegame>}}
				{pad_l1 ui_band_name_logo_random_name}
			]
		endif
		case name
		if NOT GotParam \{no_sound}
			generic_menu_pad_choose_sound
		endif
		BandInterface :SE_GetProps
		event_handlers = [
			{pad_choose ui_band_name_logo_mode params = {check_name From_Name}}
			{pad_back ui_band_name_logo_cancel_name params = {band_name_text = <band_name_text>}}
			{pad_option2 ui_band_name_logo_enter_character}
			{pad_option ui_band_name_logo_backspace}
			{pad_l1 ui_band_name_logo_toggle_case}
			{pad_up ui_band_name_logo_scroll params = {up}}
			{pad_down ui_band_name_logo_scroll}
		]
		if BandInterface :Desc_ResolveAlias \{name = alias_cursor}
			if NOT ScriptIsRunning \{ui_band_name_logo_blink_cursor}
				<resolved_id> :SE_SetProps text = qs("\L_") alpha = 1.0
				<resolved_id> :obj_spawnscript ui_band_name_logo_blink_cursor
			endif
		endif
		if BandInterface :Desc_ResolveAlias \{name = alias_band_name_letter}
			<resolved_id> :SE_SetProps alpha = 1.0
		endif
		add_user_control_helper \{text = qs("ACCEPT")
			button = green
			z = 100000}
		add_user_control_helper \{text = qs("CANCEL")
			button = red
			z = 100000}
		add_user_control_helper \{text = qs("ADD LETTER")
			button = Yellow
			z = 100000}
		add_user_control_helper \{text = qs("BACKSPACE")
			button = Blue
			z = 100000}
		BandInterface :GetSingleTag \{text_case}
		controller = ($band_name_logo_controller)
		switch (<text_case>)
			case upper
			add_user_control_helper \{text = qs("LOWER")
				button = Orange
				z = 100000}
			case lower
			add_user_control_helper \{text = qs("NUMBERS")
				button = Orange
				z = 100000}
			case number
			add_user_control_helper \{text = qs("SYMBOLS")
				button = Orange
				z = 100000}
			case Misc
			add_user_control_helper \{text = qs("ACCENTS")
				button = Orange
				z = 100000}
			case foreign
			add_user_control_helper \{text = qs("UPPER")
				button = Orange
				z = 100000}
		endswitch
	endswitch
	BandInterface :SE_SetProps {
		event_handlers = <event_handlers>
		replace_handlers
	}
endscript

script ui_band_name_logo_toggle_case 
	SetSpawnInstanceLimits \{max = 1
		management = ignore_spawn_request}
	BandInterface :GetTags
	switch (<text_case>)
		case upper
		BandInterface :SetTags \{text_case = lower}
		StringToCharArray string = <lower_characters>
		band_name_letter_text = (<char_array> [<letter_index>])
		case lower
		BandInterface :SetTags \{text_case = number}
		StringToCharArray string = <number_characters>
		band_name_letter_text = (<char_array> [0])
		case number
		BandInterface :SetTags \{text_case = Misc}
		StringToCharArray string = <misc_characters>
		band_name_letter_text = (<char_array> [0])
		case Misc
		BandInterface :SetTags \{text_case = foreign}
		StringToCharArray string = <foreign_characters>
		band_name_letter_text = (<char_array> [0])
		case foreign
		BandInterface :SetTags \{text_case = upper}
		StringToCharArray string = <upper_characters>
		band_name_letter_text = (<char_array> [<letter_index>])
	endswitch
	SoundEvent \{event = Enter_Band_Name_Caps}
	ui_band_name_logo_mode \{mode = name
		no_sound}
	BandInterface :SE_SetProps band_name_letter_text = <band_name_letter_text>
endscript

script ui_band_name_logo_random_name 
	SetSpawnInstanceLimits \{max = 1
		management = ignore_spawn_request}
	cas_random_band_name
	begin
	StringLength string = <random_name>
	if (<str_len> <= $max_band_name_size)
		break
	endif
	cas_random_band_name
	repeat
	if NOT GotParam \{no_sound}
		SoundEvent \{event = Enter_Band_Name_Caps}
	endif
	BandInterface :SE_SetProps band_name_text = <random_name>
	change band_name_logo_current_name = <random_name>
endscript

script ui_band_name_logo_scroll 
	SetSpawnInstanceLimits \{max = 1
		management = ignore_spawn_request}
	BandInterface :SE_GetProps
	BandInterface :GetTags
	switch (<text_case>)
		case upper
		StringToCharArray string = <upper_characters>
		case lower
		StringToCharArray string = <lower_characters>
		case number
		StringToCharArray string = <number_characters>
		case Misc
		StringToCharArray string = <misc_characters>
		case foreign
		StringToCharArray string = <foreign_characters>
	endswitch
	if GotParam \{char_array}
		GetArraySize <char_array>
		printstruct <...>
		i = 0
		begin
		if (<band_name_letter_text> = (<char_array> [<i>]))
			break
		endif
		i = (<i> + 1)
		repeat <array_size>
		if (<i> = <array_size>)
			return
		endif
		if GotParam \{up}
			SoundEvent \{event = Enter_Band_Name_Scroll_Up}
			if (<i> = (<array_size> - 1))
				switch (<text_case>)
					case upper
					BandInterface :SetTags \{text_case = lower}
					StringToCharArray string = <lower_characters>
					BandInterface :SetTags \{letter_index = 0}
					case lower
					BandInterface :SetTags \{text_case = number}
					StringToCharArray string = <number_characters>
					case number
					BandInterface :SetTags \{text_case = Misc}
					StringToCharArray string = <misc_characters>
					case Misc
					BandInterface :SetTags \{text_case = foreign}
					StringToCharArray string = <foreign_characters>
					case foreign
					BandInterface :SetTags \{text_case = upper}
					StringToCharArray string = <upper_characters>
					BandInterface :SetTags \{letter_index = 0}
				endswitch
				band_name_letter_text = (<char_array> [0])
			else
				band_name_letter_text = (<char_array> [(<i> + 1)])
				if ((<text_case> = upper) || (<text_case> = lower))
					BandInterface :SetTags letter_index = (<i> + 1)
				endif
			endif
			BandInterface :obj_spawnscript \{ui_band_name_logo_scale_up_arrow}
		else
			SoundEvent \{event = Enter_Band_Name_Scroll_Down}
			if (<i> = 0)
				switch (<text_case>)
					case upper
					BandInterface :SetTags \{text_case = foreign}
					StringToCharArray string = <foreign_characters>
					case lower
					BandInterface :SetTags \{text_case = upper}
					StringToCharArray string = <upper_characters>
					case number
					BandInterface :SetTags \{text_case = lower}
					StringToCharArray string = <lower_characters>
					case Misc
					BandInterface :SetTags \{text_case = number}
					StringToCharArray string = <number_characters>
					case foreign
					BandInterface :SetTags \{text_case = Misc}
					StringToCharArray string = <misc_characters>
				endswitch
				GetArraySize <char_array>
				band_name_letter_text = (<char_array> [(<array_size> - 1)])
				BandInterface :GetSingleTag \{text_case}
				if ((<text_case> = upper) || (<text_case> = lower))
					BandInterface :SetTags letter_index = (<array_size> - 1)
				endif
			else
				band_name_letter_text = (<char_array> [(<i> - 1)])
				if ((<text_case> = upper) || (<text_case> = lower))
					BandInterface :SetTags letter_index = (<i> - 1)
				endif
			endif
			BandInterface :obj_spawnscript \{ui_band_name_logo_scale_down_arrow}
		endif
	endif
	ui_band_name_logo_mode \{mode = name
		no_sound}
	BandInterface :SE_SetProps band_name_letter_text = <band_name_letter_text>
endscript

script ui_band_name_logo_enter_character 
	SetSpawnInstanceLimits \{max = 1
		management = ignore_spawn_request}
	BandInterface :SE_GetProps
	StringToCharArray string = <band_name_text>
	if GotParam \{char_array}
		GetArraySize <char_array>
		if NOT (<array_size> >= $max_band_name_size)
			band_name_text = (<band_name_text> + <band_name_letter_text>)
			SoundEvent \{event = enter_band_name_select}
			BandInterface :SE_SetProps band_name_text = <band_name_text>
			change band_name_logo_current_name = <band_name_text>
		else
			menu_scroll_end_sound
		endif
	endif
endscript

script ui_band_name_logo_backspace 
	SetSpawnInstanceLimits \{max = 1
		management = ignore_spawn_request}
	BandInterface :SE_GetProps
	StringToCharArray string = <band_name_text>
	if GotParam \{char_array}
		GetArraySize <char_array>
		text = qs("\L")
		if (<array_size> > 1)
			i = 0
			begin
			text = (<text> + (<char_array> [<i>]))
			i = (<i> + 1)
			repeat (<array_size> - 1)
			SoundEvent \{event = Enter_Band_Name_Back}
		elseif (<array_size> = 1)
			SoundEvent \{event = Enter_Band_Name_Back}
		else
			menu_scroll_end_sound
		endif
		BandInterface :SE_SetProps band_name_text = <text>
		change band_name_logo_current_name = <text>
	endif
endscript

script ui_band_name_logo_toggle_font 
	BandInterface :SE_GetProps
	GetArraySize \{$car_font_list}
	i = 0
	printstruct <...>
	begin
	if (<band_name_font> = ((($car_font_list) [<i>]).font_checksum))
		break
	endif
	i = (<i> + 1)
	repeat <array_size>
	if (<i> >= (<array_size> - 1))
		i = 0
	else
		i = (<i> + 1)
	endif
	SoundEvent \{event = Enter_Band_Name_Caps}
	BandInterface :SE_SetProps band_name_font = ((($car_font_list) [<i>]).font_checksum)
endscript

script ui_band_name_logo_blink_cursor 
	SetSpawnInstanceLimits \{max = 1
		management = ignore_spawn_request}
	begin
	SE_SetProps \{alpha = 0.0
		time = 0.25
		motion = ease_out}
	SE_WaitProps
	SE_SetProps \{alpha = 1.0
		time = 0.25
		motion = ease_out}
	SE_WaitProps
	repeat
endscript

script ui_band_name_logo_warning 
	SetSpawnInstanceLimits \{max = 1
		management = kill_oldest}
	GetTags
	BandInterface :SE_SetProps \{band_name_info_text = qs(0xdb65edaa)}
	Wait \{4.0
		seconds}
	if ((GotParam from_boot) || (GotParam from_save))
		BandInterface :SE_SetProps \{band_name_info_text = qs(0xa800ef0f)}
	else
		BandInterface :SE_SetProps band_name_info_text = <random_name_tip>
	endif
endscript

script ui_band_name_logo_scale_up_arrow 
	SetSpawnInstanceLimits \{max = 1
		management = kill_oldest}
	BandInterface :SE_SetProps \{name_arrow_up_scale = 1.25
		time = 0.1}
	Wait \{0.1
		seconds}
	BandInterface :SE_SetProps \{name_arrow_up_scale = 1.0
		time = 0.05}
endscript

script ui_band_name_logo_scale_down_arrow 
	SetSpawnInstanceLimits \{max = 1
		management = kill_oldest}
	BandInterface :SE_SetProps \{name_arrow_dn_scale = 1.25
		time = 0.1
		motion = ease_out}
	Wait \{0.1
		seconds}
	BandInterface :SE_SetProps \{name_arrow_dn_scale = 1.0
		time = 0.1
		motion = ease_out}
endscript

script ui_band_name_logo_cancel_name 
	BandInterface :SE_SetProps band_name_text = <band_name_text>
	change band_name_logo_current_name = <band_name_text>
	if ui_band_name_is_valid text = <band_name_text>
		ui_band_name_logo_mode \{mode = main
			From_Name}
	else
		BandInterface :obj_spawnscript \{ui_band_name_logo_warning}
	endif
endscript

script edit_band_name_online_confirmation 
	destroy_generic_popup
	if GotParam \{logoff}
		LogOut
	endif
	if GotParam \{go_back}
		generic_event_back
	endif
endscript

script ui_band_name_logo_back 
	create_loading_screen \{keep_menu_music}
	generic_event_back
endscript
