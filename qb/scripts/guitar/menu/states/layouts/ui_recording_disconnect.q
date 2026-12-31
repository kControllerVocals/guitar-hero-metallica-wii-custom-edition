
script ui_create_recording_disconnect \{training = 0}
	player = 1
	begin
	FormatText checksumname = volume_event_handler 'jam_volume_event_handler_%s' s = <player>
	if ScreenElementExists id = <volume_event_handler>
		DestroyScreenElement id = <volume_event_handler>
	endif
	FormatText checksumname = pan_event_handler 'jam_pan_event_handler_%s' s = <player>
	if ScreenElementExists id = <pan_event_handler>
		DestroyScreenElement id = <pan_event_handler>
	endif
	FormatText checksumname = bpm_event_handler 'jam_bpm_event_handler_%s' s = <player>
	if ScreenElementExists id = <bpm_event_handler>
		DestroyScreenElement id = <bpm_event_handler>
	endif
	FormatText checksumname = tuning_event_handler 'jam_tuning_event_handler_%s' s = <player>
	if ScreenElementExists id = <tuning_event_handler>
		DestroyScreenElement id = <tuning_event_handler>
	endif
	player = (<player> + 1)
	repeat 4
	if ScreenElementExists \{id = vmenu_marker}
		LaunchEvent \{type = unfocus
			target = vmenu_marker}
	endif
	if jam_studio_element :Desc_ResolveAlias \{name = marker_box}
		if ScreenElementExists id = <resolved_id>
			<resolved_id> :SetProps pos = (-27.0, 800.0)
		endif
	endif
	if ScreenElementExists \{id = jam_marker_container}
		DestroyScreenElement \{id = jam_marker_container}
	endif
	if ScreenElementExists \{id = change_marker_option_event_handler}
		DestroyScreenElement \{id = change_marker_option_event_handler}
	endif
	if ScreenElementExists \{id = popup_warning_container}
		ui_destroy_recording_disconnect
	endif
	if (($in_pause_menu) = 1)
		jam_band_remove_pause
	endif
	if loading_screen_exists
		destroy_loading_screen
	endif
	if (<training> = 1)
		options = [
			{
				func = ui_recording_disconnect_quit
				func_params = {<...>}
				text = qs("QUIT")
				sound_func = nullscript
			}
		]
	elseif GotParam \{recording_studio}
		options = [
			{
				func = ui_recording_disconnect_continue
				func_params = {<...>}
				text = qs("OK")
				sound_func = nullscript
			}
		]
	else
		options = [
			{
				func = ui_recording_disconnect_continue
				func_params = {<...>}
				text = qs("CONTINUE")
				sound_func = nullscript
			}
			{
				func = ui_recording_disconnect_quit
				text = qs("QUIT")
				sound_func = nullscript
			}
		]
	endif
	create_popup_warning_menu {
		title = qs("WARNING")
		textblock = {
			text = qs("")
		}
		options = <options>
		player_device = ($primary_controller)
	}
	PopupElement :SetTags \{is_disconnect_warning = true}
	if (<training> = 1)
		KillSpawnedScript \{id = jam_tutorial_topic_spawn}
		KillSpawnedScript \{id = jam_tutorial_spawns}
		training_destroy_narrator_icons
		change \{jam_tutorial_status = inactive}
	endif
	if GotParam \{recording_studio}
		if (<training> = 1)
			PopupElement :obj_spawnscript ui_recording_studio_disconnect_update params = {training = <training>}
		else
			PopupElement :obj_spawnscript \{ui_recording_studio_disconnect_update}
		endif
	else
		if GotParam \{from_soundboard}
			PopupElement :obj_spawnscript \{ui_recording_studio_disconnect_update
				params = {
					from_soundboard
				}}
		else
			PopupElement :obj_spawnscript \{ui_recording_studio_disconnect_update}
		endif
	endif
endscript

script ui_destroy_recording_disconnect 
	destroy_popup_warning_menu
	set_recording_disconnect_inactive
endscript

script ui_recording_disconnect_update \{training = 0}
	old_text = qs("YOU ARE ROCKING OUT A BIT TOO HARD!")
	begin
	text = qs("")
	GetControllerType controller = ($primary_controller)
	GetActiveControllers
	<is_active_controller> = (<active_controllers> [($primary_controller)])
	if (((<controller_type> != guitar) && (<controller_type> != drum)) || <is_active_controller> != 1)
		if (<training> = 1)
			text = qs("YOU ARE ROCKING OUT A BIT TOO HARD!\n\nYou must connect either a Guitar or Drum Controller to continue.")
		else
			text = qs("YOU ARE ROCKING OUT A BIT TOO HARD!\n\nYou must connect either a Guitar or Drum Controller to continue recording.")
		endif
	else
		if (<controller_type> = guitar)
			text = (<text> + qs("Your Guitar Controller is connected!"))
		elseif (<controller_type> = drum)
			if isRBDrum controller = ($primary_controller)
				text = (<text> + qs("Your Four Pad Drum Controller is connected!"))
			else
				text = (<text> + qs("Your Guitar Hero Drum Controller is connected!"))
			endif
		endif
	endif
	if NOT (<old_text> = <text>)
		SE_SetProps {PopupBody_text = <text>}
		old_text = <text>
	endif
	Wait \{5
		gameframes}
	repeat
endscript

script ui_recording_studio_disconnect_update 
	old_text = qs("YOU ARE ROCKING OUT A BIT TOO HARD!")
	begin
	text = qs("")
	GetControllerType controller = ($primary_controller)
	GetActiveControllers
	<is_active_controller> = (<active_controllers> [($primary_controller)])
	if (<is_active_controller> != 1)
		if GotParam \{from_soundboard}
			text = qs("YOU ARE ROCKING OUT A BIT TOO HARD!\n\nYou must connect either a Guitar or Drum Controller to continue.")
		else
			text = qs("YOU ARE ROCKING OUT A BIT TOO HARD!\n\nYou must connect either a Guitar or Drum Controller to continue recording.")
		endif
	else
		if (<controller_type> = guitar)
			text = (<text> + qs("Your Guitar Controller is connected!"))
		elseif (<controller_type> = drum)
			if isRBDrum controller = ($primary_controller)
				text = (<text> + qs("Your Four Pad Drum Controller is connected!"))
			else
				text = (<text> + qs("Your Guitar Hero Drum Controller is connected!"))
			endif
		else
			if GotParam \{from_soundboard}
				text = qs("YOU ARE ROCKING OUT A BIT TOO HARD!\n\nYou must connect either a Guitar or Drum Controller to continue.")
			else
				text = qs("YOU ARE ROCKING OUT A BIT TOO HARD!\n\nYou must connect either a Guitar or Drum Controller to continue recording.")
			endif
		endif
	endif
	if NOT (<old_text> = <text>)
		SE_SetProps {PopupBody_text = <text>}
		old_text = <text>
	endif
	Wait \{5
		gameframes}
	repeat
endscript

script ui_recording_disconnect_continue 
	GetControllerType controller = ($primary_controller)
	if NOT ((<controller_type> = guitar) || (<controller_type> = drum))
		menu_scroll_end_sound
		return
	endif
	GetActiveControllers
	<is_active_controller> = (<active_controllers> [($primary_controller)])
	if (<is_active_controller> != 1)
		menu_scroll_end_sound
		return
	endif
	if ui_event_exists_in_stack \{name = 'jam_tutorials'}
		generic_event_back \{state = uistate_jam_tutorials}
	elseif ScreenElementExists \{id = jam_song_select_container}
		destroy_jam_song_select_menu
		generic_event_back \{state = UIstate_jam_select_song}
		create_loading_screen
	else
		generic_event_back \{data = {
				editing = 1
			}}
	endif
endscript

script ui_recording_disconnect_quit 
	if ui_event_exists_in_stack \{name = 'jam_tutorials'}
		change \{g_in_tutorial = 0}
		change \{g_jam_tutorial = 0}
		generic_event_back \{state = uistate_jam_tutorials}
	elseif ui_event_exists_in_stack \{name = 'extras'}
		generic_event_back \{state = uistate_extras}
	else
		create_loading_screen
		Wait \{3
			gameframes}
		generic_event_back \{state = UIstate_mainmenu}
	endif
endscript
