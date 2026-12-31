
script ui_create_options_data_delete 
	if loading_screen_exists
		destroy_loading_screen
	endif
	if IsLoggedIn
		create_new_generic_popup \{popup_type = yes_no_menu
			title = qs("Error")
			text = qs(0xf2366899)
			yes_func = reset_data_online_confirmation
			yes_func_params = {
				logoff
			}
			no_func = reset_data_online_confirmation
			no_func_params = {
				go_back
			}}
	elseif NOT GotParam \{really}
		create_popup_warning_menu \{textblock = {
				text = qs("Are you sure you want to reset your progress and overwrite your current save??")
			}
			options = [
				{
					func = generic_event_replace
					func_params = {
						state = uistate_options_data_delete
						data = {
							really = 1
						}
					}
					text = qs("I'M SURE")
				}
				{
					func = ui_options_data_delete_select_back
					text = qs("CANCEL")
				}
			]
			focus_index = 1}
	elseif NOT GotParam \{confirm}
		create_popup_warning_menu \{textblock = {
				text = qs("Are you really sure you want to reset your progress and overwrite your current save?  All career progress, cash earned, items unlocked, rock stars created, etc. will be lost!")
			}
			options = [
				{
					func = generic_event_replace
					func_params = {
						state = uistate_memcard
						data = {
							type = replace
						}
					}
					text = qs("I'M REALLY SURE")
				}
				{
					func = ui_options_data_delete_select_back
					text = qs("CANCEL")
				}
			]
			focus_index = 1}
	else
		spawnscriptnow \{ui_options_data_delete}
		Menu_Music_Off
	endif
endscript

script ui_destroy_options_data_delete 
	destroy_popup_warning_menu
endscript

script ui_options_data_delete 
	create_popup_warning_menu \{textblock = {
			text = qs(0xbcacfe8f)
		}}
	Wait \{1
		second}
	get_savegame_from_controller controller = ($primary_controller)
	GetGlobalTags \{user_options
		params = {
			autosave
		}}
	reset_globaltags savegame = <savegame>
	get_band_info
	SetGlobalTags savegame = <savegame> <band_info> params = {($default_bandtags)}
	DeleteDWCProfile index = ($current_band - 1)
	SetGlobalTags \{user_options
		params = {
			autosave = 1
		}}
	ui_event_wait_for_safe
	create_loading_screen
	ui_memcard_autosave \{event = menu_change
		state = UIstate_boot_iis
		data = {
			clear_previous_stack
			need_loading_screen
		}}
endscript

script reset_data_online_confirmation 
	destroy_generic_popup
	if GotParam \{logoff}
		LogOut
		generic_event_replace \{state = uistate_options_data_delete}
	endif
	if GotParam \{go_back}
		generic_event_back
	endif
endscript

script ui_options_data_delete_select_back 
	create_loading_screen
	generic_event_back
endscript
