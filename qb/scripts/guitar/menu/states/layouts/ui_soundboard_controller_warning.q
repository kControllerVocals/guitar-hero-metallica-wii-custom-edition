
script attempt_to_enter_soundboard 
	if is_guitar_or_drum_connected
		proceed_to_soundboard
	else
		display_warning
	endif
endscript

script is_guitar_or_drum_connected 
	if IsGuitarController controller = ($primary_controller)
		return \{true}
	elseif IsDrumController controller = ($primary_controller)
		return \{true}
	endif
	return \{false}
endscript

script proceed_to_soundboard 
	generic_event_choose \{state = UIstate_soundboard}
endscript

script display_warning 
	generic_event_choose \{state = uistate_soundboard_controller_warning}
endscript

script ui_create_soundboard_controller_warning controller = ($primary_controller)
	create_popup_warning_menu \{textblock = {
			text = qs(0xca976f1e)
			dims = (800.0, 400.0)
			scale = 0.55
		}
		no_background
		menu_pos = (640.0, 520.0)
		options = [
			{
				func = generic_event_back
				text = qs("GO BACK")
			}
			{
				func = generic_event_back
				func_params = {
					state = UIstate_mainmenu
				}
				text = qs("RETURN TO MAIN MENU")
			}
		]}
endscript

script ui_destroy_soundboard_controller_warning 
	destroy_popup_warning_menu
endscript
