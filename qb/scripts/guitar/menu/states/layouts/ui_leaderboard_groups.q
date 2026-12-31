
script ui_create_leaderboard_groups 
	change \{rich_presence_context = presence_leaderboards}
	make_generic_menu {
		title = qs("LEADERBOARDS")
		exclusive_device = ($primary_controller)
	}
	add_generic_menu_text_item \{text = qs("INDIVIDUAL SONGS")
		pad_choose_script = ui_leaderboard_group_select
		pad_choose_params = {
			group = song
		}}
	add_generic_menu_text_item \{text = qs("CAREER MODE")
		pad_choose_script = ui_leaderboard_group_select
		pad_choose_params = {
			group = career
		}}
	menu_finish
endscript

script ui_destroy_leaderboard_groups 
	generic_ui_destroy
endscript

script check_for_leaderboard_avail 
	text = qs("")
	if NOT IsLoggedIn
		text = qs(0x734ff928)
	elseif NOT IsLoggedIn \{agora}
		text = qs(0x5362a397)
	endif
	if NOT (<text> = qs(""))
		if ScreenElementExists \{id = current_menu}
			LaunchEvent \{type = unfocus
				target = current_menu}
		endif
		create_net_popup title = qs("ERROR") popup_text = <text>
		Wait \{3
			seconds}
		destroy_net_popup
		if ScreenElementExists \{id = current_menu}
			LaunchEvent \{type = focus
				target = current_menu}
		endif
		return \{false}
	endif
	return \{true}
endscript

script ui_leaderboard_group_select 
	if NOT check_for_leaderboard_avail
		return
	endif
	create_loading_screen
	change current_leaderboard_group = <group>
	if (<group> = song)
		if isXenon
			change \{current_leaderboard_array = $master_leaderboard_song_list}
		else
			change \{current_leaderboard_array = $master_leaderboard_song_list_ps3}
		endif
		generic_event_choose \{state = UIstate_leaderboard_instrument}
	else
		if isXenon
			change \{current_leaderboard_array = $master_leaderboard_career_list}
		else
			change \{current_leaderboard_array = $master_leaderboard_career_list_ps3}
		endif
		generic_event_choose \{state = UIstate_leaderboard_list}
	endif
endscript
