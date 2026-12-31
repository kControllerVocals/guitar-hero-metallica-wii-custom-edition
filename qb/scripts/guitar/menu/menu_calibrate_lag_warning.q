calibrate_lag_warning_menu_font = fontgrid_title_a1

script create_calibrate_lag_warning_menu \{Body = qs("To calibrate lag, this song must be restarted.  You will lose all unsaved progress if you restart.  Are you sure you want to continue?")
		cancel_script = generic_event_back
		yes_func_params = {
		}}
	fadetoblack \{on
		time = 0
		alpha = 1
		z_priority = 100011}
	disable_pause
	if NOT GotParam \{controller}
		<controller> = $primary_controller
	endif
	create_popup_warning_menu {
		textblock = {
			text = <Body>
			dims = (800.0, 400.0)
			scale = 0.85
		}
		player_device = <controller>
		no_background
		menu_pos = (640.0, 480.0)
		options = [
			{
				func = <cancel_script>
				text = qs("CANCEL")
			}
			{
				func = menu_calibrate_lag_warning_select_yes
				func_params = <yes_func_params>
				text = qs("CALIBRATE")
			}
		]
	}
	fadetoblack \{off
		time = 0
		no_wait}
endscript

script destroy_calibrate_lag_warning_menu 
	destroy_popup_warning_menu
endscript

script menu_calibrate_lag_warning_select_yes 
	fadetoblack \{on
		time = 0
		alpha = 1
		z_priority = 100011}
	kill_intro_celeb_ui
	ResetScoreUpdateReady
	GH3_SFX_fail_song_stop_sounds
	generic_event_choose event = menu_replace state = UIstate_options_calibrate_lag data = {from_in_game = 1 <...>}
endscript
