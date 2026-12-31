
script ui_create_leaderboard_empty 
	<text> = qs("Unable to access the leaderboards at this time, please try again later.")
	if IsLoggedIn \{agora}
		<text> = qs(0x26393c6b)
	endif
	if NOT NetSessionFunc \{func = is_lobby_available}
		<text> = qs("The game servers are currently unavailable. Please try again later.")
	endif
	create_popup_warning_menu {
		exclusive_device = ($lb_controller)
		title = qs("WARNING")
		textblock = {
			text = <text>
		}
		options = [
			{
				func = generic_event_back
				text = qs("CONTINUE")
				sound_func = nullscript
			}
		]
	}
	SetButtonEventMappings \{unblock_menu_input}
	destroy_loading_screen
endscript

script ui_destroy_leaderboard_empty 
	destroy_popup_warning_menu
endscript
