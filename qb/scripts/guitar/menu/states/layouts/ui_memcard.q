ps3_autosave_warning_shown = 0
memcard_state_active = 0
memcard_reenable_home_button = false
memcard_initial_boot = 0
save_message_start_time = -1

script ui_init_memcard 
	memcard_controller_reset
	if (<type> = autosave)
		stars
		if IsPs3
			printf \{'Regular PS3 save'}
			memcard_controller_add controller = ($primary_controller) requested_autosave = <requested_autosave>
		else
			if GotParam \{event_params}
				if StructureContains Structure = <event_params> data
					if StructureContains Structure = (<event_params>.data) savegame
						printf 'Saving specific savegame %d' d = ((<event_params>.data).savegame)
						memcard_controller_add controller = ((<event_params>.data).savegame) requested_autosave = <requested_autosave>
						done_something = 1
					elseif StructureContains Structure = (<event_params>.data) all_active_players
						memcard_controller_add_signed_in_and_valid
						done_something = 1
					endif
				endif
			endif
			if NOT GotParam \{done_something}
				printf 'Saving primary controller %d' d = ($primary_controller)
				memcard_controller_add controller = ($primary_controller)
			endif
		endif
		stars
	endif
endscript
memcard_after_func = none

script ui_create_memcard \{event_params = {
			event = menu_back
		}}
	ui_print_states
	printstruct <...>
	get_home_button_allowed
	if (<disabled> = 1)
		change \{memcard_reenable_home_button = false}
	else
		change \{memcard_reenable_home_button = true}
		set_home_button_notallowed
	endif
	change \{memcard_state_active = 1}
	if ($is_network_game = 1)
		original_type = <type>
		GameMode_GetType
		if (<type> = career)
			spawn_player_drop_listeners \{drop_player_script = net_career_memcard_drop_player
				end_game_script = net_career_memcard_end_game}
		endif
		type = <original_type>
	endif
	startrendering
	printscriptinfo \{'ui_create_memcard dump'}
	call = null
	save_or_load = null
	CreateScreenElement {
		type = ContainerElement
		parent = root_window
		id = current_menu
		pos = (0.0, 0.0)
		just = [left center]
		z_priority = 0
		tags = {
			type = <type>
			event_params = <event_params>
			signin_changed = ($respond_to_signin_changed)
		}
	}
	change \{respond_to_signin_changed = 1}
	finished_with_ui_stack = 0
	switch <type>
		case boot
		change \{memcard_initial_boot = 1}
		printf \{qs(0x142a9fd4)}
		call = wii_memcard_sequence_begin_bootup
		StorageSelectorForce = 1
		<save_or_load> = loading
		case autosave
		printf \{qs(0xf82e74dc)}
		if ($enable_saving = 0)
			SetGlobalTags \{user_options
				params = {
					autosave = $enable_saving
				}}
		endif
		GetSavegameFromController controller = ($primary_controller)
		if is_autosave_on savegame = <savegame>
			call = wii_memcard_sequence_begin_autosave
		else
			call = null
			ui_event_wait <event_params>
			<finished_with_ui_stack> = 1
		endif
		<save_or_load> = Saving
		case autoload
		printf \{qs(0x9d6ee9cd)}
		call = wii_memcard_sequence_begin_autoload
		<save_or_load> = loading
		case save
		printf \{qs(0x05b00499)}
		call = wii_memcard_sequence_begin_save
		<save_or_load> = Saving
		case load
		printf \{qs(0x60f09988)}
		call = wii_memcard_sequence_begin_load
		<save_or_load> = loading
		case replace
		printf \{qs(0x57265051)}
		call = wii_memcard_sequence_begin_replace
		<save_or_load> = Saving
		case save_jam
		printf \{qs(0x3e382643)}
		call = wii_memcard_sequence_begin_save_jam
		<save_or_load> = Saving
		case load_jam
		printf \{qs(0x5ebcf25b)}
		call = wii_memcard_sequence_begin_load_jam
		<save_or_load> = loading
		case delete_jam
		printf \{qs(0xa07fe43f)}
		call = wii_memcard_sequence_begin_delete_jam
		<save_or_load> = deleting
		case rename_jam
		printf \{qs(0x627810d6)}
		call = wii_memcard_sequence_begin_rename_jam
		<save_or_load> = Saving
	endswitch
	if (<type> = autosave)
		if NOT memcard_controller_get_next
			if StructureContains Structure = <event_params> data
				if StructureContains Structure = (<event_params>.data) need_loading_screen
					spawnscriptnow ps2_create_loading_screen_and_wait params = {<event_params>}
					return
				endif
				if StructureContains Structure = (<event_params>.data) force_memcard_after_func
					if ($memcard_after_func != none)
						spawnscriptnow ($memcard_after_func) params = {success}
						change \{memcard_after_func = none}
					endif
				endif
			endif
			hide_glitch \{num_frames = 4}
			if (<finished_with_ui_stack> = 0)
				spawnscriptnow ui_memcard_finish params = {<...> success}
			else
				spawnscriptnow ui_memcard_finish params = {<...> success already_cleared_ui_stack}
			endif
			return
		endif
	endif
	if isXenon
		if NetSessionFunc func = XenonIsGuest params = {controller_index = <controller>}
			printf 'Controller %d is guest, aborting memcard' d = <controller>
			ui_event_wait <event_params>
			return
		endif
		if NOT CheckForSignIn local controller_index = <controller>
			printf 'Controller %d not signed in, aborting' d = <controller>
			ui_event_wait <event_params>
			return
		endif
	endif
	if IsPs3
		if is_autosave_on \{savegame = 0}
			if ($ps3_autosave_warning_shown = 0)
				change \{ps3_autosave_warning_shown = 1}
				do_ps3_memcard_warning func = <call> func_params = <...>
				return
			endif
		endif
	endif
	if (<type> = load)
		if GotParam \{need_loading_screen}
			create_wii_saveload_screen header = qs("WARNING") message = load_ingame_warning option1_text = qs("CANCEL") option2_text = qs("I'M SURE") option1_script = ui_wii_trc_handle_action option2_script = display_and_continue_access option1_params = {action = leave_saveload_flow need_loading_screen} option2_params = {<...>}
		else
			create_wii_saveload_screen header = qs("WARNING") message = load_ingame_warning option1_text = qs("CANCEL") option2_text = qs("I'M SURE") option1_script = ui_wii_trc_handle_action option2_script = display_and_continue_access option1_params = {action = leave_saveload_flow} option2_params = {<...>}
		endif
	elseif (<type> = save)
		if GotParam \{need_loading_screen}
			create_wii_saveload_screen header = qs("WARNING") message = save_ingame_warning option1_text = qs("CANCEL") option2_text = qs("I'M SURE") option1_script = ui_wii_trc_handle_action option2_script = display_and_continue_access option1_params = {action = leave_saveload_flow need_loading_screen} option2_params = {<...>}
		else
			create_wii_saveload_screen header = qs("WARNING") message = save_ingame_warning option1_text = qs("CANCEL") option2_text = qs("I'M SURE") option1_script = ui_wii_trc_handle_action option2_script = display_and_continue_access option1_params = {action = leave_saveload_flow} option2_params = {<...>}
		endif
	else
		spawnscriptnow display_and_continue_access params = {<...>}
	endif
endscript

script display_and_continue_access 
	if (<call> != null)
		if loading_screen_exists
			destroy_loading_screen
		endif
		fadetoblack \{off
			time = 0
			no_wait}
		destroy_wii_saveload_screen
		GetStartTime
		change save_message_start_time = <StartTime>
		if NOT ProgressFileExists
			<save_or_load> = Saving
		endif
		if NOT ($enable_saving = 0)
			if NOT (<type> = replace)
				create_wii_saveload_screen header = qs(0x0bc7ea42) message = <save_or_load>
			endif
			guarantee_no_loading_screen
			Wait \{15
				gameframes}
		endif
	endif
	<call> <...>
	if IsNgc
		memcard_sequence_reset_flags
		if GotParam \{need_loading_screen}
			show_wii_handle_trc event_params = {memcard_status = <memcard_status> event_params = <event_params> type = <type>} need_loading_screen
		else
			show_wii_handle_trc event_params = {memcard_status = <memcard_status> event_params = <event_params> type = <type>}
		endif
	endif
endscript

script ui_destroy_memcard 
	if ScreenElementExists \{id = wii_trc_container}
		destroy_wii_trc_menu
	endif
	if ($memcard_reenable_home_button = true)
		set_home_button_allowed
	endif
	if ScreenElementExists \{id = current_menu}
		current_menu :Die
	endif
	clean_up_user_control_helpers
	spawnscriptnow \{memcard_sequence_cleanup_generic}
	change \{memcard_state_active = 0}
endscript

script ui_deinit_memcard 
	ui_options_audio_set_dolby_digital
	update_all_volumes
	refresh_autokick_cheat
	change \{memcard_initial_boot = 0}
endscript

script ui_memcard_finish 
	ui_event_get_stack
	if ($shutdown_game_for_signin_change_flag = 1)
		return
	endif
	current_menu :GetTags
	if NOT (<type> = boot)
		change respond_to_signin_changed = <signin_changed>
	endif
	if (<type> = autosave)
		if memcard_controller_has_next
			MC_WaitAsyncOpsFinished
			memcard_cleanup_messages
			if ScreenElementExists \{id = current_menu}
				current_menu :Die
			endif
			ui_create_memcard {
				controller = <controller>
				type = <type>
				event_params = <event_params>
			}
			return
		endif
	endif
	if GotParam \{need_loading_screen}
		create_loading_screen
		Wait \{5
			gameframes}
	elseif GotParam \{event_params}
		if StructureContains Structure = <event_params> data
			if StructureContains Structure = (<event_params>.data) need_loading_screen
				create_loading_screen
			endif
		endif
	endif
	if GotParam \{success}
		if NOT current_band_save_created
			if NOT GotParam \{controller}
				controller = ($primary_controller)
			endif
			if GotParam \{controller}
				get_savegame_from_controller controller = <controller>
				get_current_band_info
				SetGlobalTags savegame = <savegame> <band_info> params = {save_created = 1}
			else
			endif
		endif
	endif
	switch <type>
		case boot
		if current_band_has_band_name
			hide_glitch \{num_frames = 5}
			ui_event_wait \{event = menu_replace
				data = {
					state = uistate_mainmenu_intro
				}}
		else
			if NOT GotParam \{boot_disable_saveload}
				hide_glitch \{num_frames = 5}
				ui_event_wait \{event = menu_replace
					data = {
						state = uistate_band_name_logo
						from_boot = 1
					}}
			else
				hide_glitch \{num_frames = 5}
				ui_event_wait \{event = menu_replace
					data = {
						state = uistate_mainmenu_intro
					}}
			endif
		endif
		case autosave
		if ScriptIsRunning \{handle_signin_changed}
			mark_safe_for_shutdown
			return
		endif
		if NOT GotParam \{already_cleared_ui_stack}
			if GotParam \{success}
				ui_event_wait <event_params>
			elseif GotParam \{failed}
				ui_event_wait <event_params>
			endif
		endif
		case autoload
		if GotParam \{success}
			ui_event_wait event = menu_replace data = {state = uistate_boot_download_scan event_params = <event_params> controller = <controller>}
		elseif GotParam \{failed}
			ui_event_wait <event_params>
		endif
		case save
		if GotParam \{success}
			ui_event_wait <event_params>
		elseif GotParam \{failed}
			ui_event_wait <event_params>
		endif
		case load
		if GotParam \{success}
			ui_event_wait <event_params>
		elseif GotParam \{failed}
			ui_event_wait \{event = menu_back}
		endif
		case replace
		if GotParam \{success}
			generic_event_choose \{no_sound
				state = UIstate_boot_iis
				data = {
					clear_previous_stack
					need_loading_screen
				}}
		elseif GotParam \{failed}
			ui_event_wait <event_params>
		endif
		case save_jam
		if GotParam \{success}
			ui_event <event_params>
		elseif GotParam \{failed}
			ui_event <event_params>
		endif
		case load_jam
		if GotParam \{success}
			ui_event <event_params>
			change \{jam_selected_song = $memcard_jamsession_file_name}
		elseif GotParam \{failed}
			ui_event \{event = menu_back}
		endif
		case delete_jam
		if GotParam \{success}
			ui_event <event_params>
		elseif GotParam \{failed}
			ui_event \{event = menu_back}
		endif
		case rename_jam
		if GotParam \{success}
			ui_event <event_params>
		elseif GotParam \{failed}
			ui_event \{event = menu_back}
		endif
		case secondary_signin_load
		ScriptAssert \{qs("\Ldeprecated")}
		if GotParam \{success}
			ui_event_wait <event_params>
		elseif GotParam \{failed}
			ui_event_wait \{event = menu_back}
		endif
		default
		printf qs(0x6c0b4ff6) t = <type>
		ScriptAssert \{qs(0x68b00d96)}
	endswitch
	if GlobalExists \{name = debug_unlockall}
		if ((<type> = boot) || (<type> = autoload) || (<type> = load))
			playday_unlockall
		endif
	endif
	if ($memcard_after_func != none)
		if GotParam \{success}
			($memcard_after_func) success
		elseif GotParam \{failed}
			($memcard_after_func) failed
		else
			ScriptAssert \{'Yeah, something is wrong'}
		endif
		change \{memcard_after_func = none}
	endif
endscript

script ui_memcard_autosave \{event = menu_back
		data = {
		}}
	if GotParam \{state}
		data = {<data> state = <state>}
	endif
	if ScreenElementExists \{id = menu_backdrop_container}
		DestroyScreenElement \{id = menu_backdrop_container}
	endif
	generic_event_choose no_sound state = uistate_memcard data = {type = autosave event_params = {event = <event> data = <data>}}
endscript

script ui_memcard_autosave_replace \{event = menu_back
		data = {
		}}
	if GotParam \{state}
		data = {<data> state = <state>}
	endif
	if ScreenElementExists \{id = menu_backdrop_container}
		DestroyScreenElement \{id = menu_backdrop_container}
	endif
	ui_event event = menu_replace data = {state = uistate_memcard type = autosave event_params = {event = <event> data = <data>}}
endscript

script ui_memcard_autoload \{this_event = menu_change
		event = menu_replace
		data = {
		}}
	if GotParam \{state}
		data = {<data> state = <state>}
	endif
	generic_event_choose no_sound event = <this_event> state = uistate_memcard data = {type = autoload event_params = {event = <event> data = <data>} controller = <controller>}
endscript

script ui_memcard_save \{event = menu_replace
		data = {
		}}
	if GotParam \{state}
		data = {<data> state = <state>}
	endif
	generic_event_choose state = uistate_memcard data = {type = save event_params = {event = <event> data = <data>}}
endscript

script ui_memcard_load \{this_event = menu_change
		event = menu_replace
		data = {
		}}
	if GotParam \{state}
		data = {<data> state = <state>}
	endif
	generic_event_choose event = <this_event> state = uistate_memcard data = {type = load event_params = {event = <event> data = <data>}}
endscript
jam_memcard_signin_save_after_func = none

script jam_memcard_signin_load_after_func 
	change \{memcard_after_func = $jam_memcard_signin_save_after_func}
endscript

script ui_memcard_save_jam \{event = menu_replace
		data = {
		}}
	if GotParam \{state}
		data = {<data> state = <state>}
	endif
	generic_event_choose no_sound state = uistate_memcard data = {type = save_jam event_params = {event = <event> data = <data>}}
endscript

script ui_memcard_rename_jam \{event = menu_replace
		data = {
		}}
	if GotParam \{state}
		data = {<data> state = <state>}
	endif
	generic_event_choose state = uistate_memcard data = {type = rename_jam event_params = {event = <event> data = <data>}}
endscript

script ui_memcard_delete_jam \{event = menu_replace
		data = {
		}}
	if GotParam \{state}
		data = {<data> state = <state>}
	endif
	generic_event_choose state = uistate_memcard data = {type = delete_jam event_params = {event = <event> data = <data>}}
endscript

script ui_memcard_secondary_siginin_load \{event = menu_replace
		data = {
		}}
	ScriptAssert \{qs("\Ldeprecated")}
	generic_event_choose state = <state>
endscript
memcard_controller_iterator = 0
memcard_controller_list = [
]

script memcard_controller_reset 
	change \{memcard_controller_iterator = 0}
	change \{memcard_controller_list = [
		]}
endscript

script memcard_controller_add \{requested_autosave = 0}
	if isXenon
		if NOT CheckForSignIn local controller_index = <controller>
			printf qs("\LNot signed in memcard_controller_add %d") d = <controller>
			return
		endif
		if NetSessionFunc func = XenonIsGuest params = {controller_index = <controller>}
			printf qs("\LGuest in memcard_controller_add %d") d = <controller>
			return
		endif
	endif
	get_savegame_from_controller controller = <controller>
	GetGlobalTags savegame = <savegame> user_options
	if (<requested_autosave> = 0)
		if (<autosave> = 0)
			printf qs("\LNo autosave on memcard_controller_add %i") i = <controller>
			return
		endif
	endif
	if NOT ArrayContains array = $memcard_controller_list contains = <controller>
		AddArrayElement array = $memcard_controller_list element = <controller>
		change memcard_controller_list = <array>
	endif
endscript

script memcard_controller_add_signed_in_and_valid 
	memcard_controller_add controller = ($primary_controller)
	printf 'memcard_controller_add_signed_in_and_valid - Saving %d' d = ($primary_controller)
endscript

script memcard_controller_has_next 
	GetArraySize \{$memcard_controller_list}
	if ($memcard_controller_iterator < <array_size>)
		return \{true}
	endif
	return \{false}
endscript

script memcard_controller_get_next 
	GetArraySize \{$memcard_controller_list}
	if ($memcard_controller_iterator < <array_size>)
		ctl = ($memcard_controller_list [($memcard_controller_iterator)])
		change memcard_controller_iterator = ($memcard_controller_iterator + 1)
		return true controller = <ctl>
	endif
	return \{false}
endscript

script memcard_guest_profile_warning 
	change \{MemcardDoneScript = memcard_sequence_generic_done}
	<options_array> = [
		{
			func = {signin_warning_select_signin params = {allow_back = 1}}
			text = qs("SIGN IN")
		}
		{
			func = memcard_disable_saves_and_quit
			text = qs("CONTINUE WITHOUT SAVING")
		}
		{
			func = {generic_event_replace params = {state = UIstate_boot_iis}}
			text = qs("CANCEL")
		}
	]
	create_popup_warning_menu {
		textblock = {
			text = qs("You are signed in as a guest. Guest profiles cannot save their progress or settings. Do you wish to continue without saving?")
			pos = (640.0, 380.0)
			scale = 0.6
		}
		player_device = ($primary_controller)
		menu_pos = (640.0, 465.0)
		dialog_pos = (640.0, 455.0)
		options = <options_array>
	}
endscript
