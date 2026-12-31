
script ui_init_popup_video 
	PushVideoVenues
endscript

script ui_create_popup_video 
	menu_start_transition
	FormatText checksumname = popup_global '%s_popup_video' s = ($permanent_songlist_props.($current_song).name)
	if NOT GlobalExists name = <popup_global>
		printf qs("\LNo popup global structure exists for song %s, quitting...") s = ($permanent_songlist_props.($current_song).name)
		ui_event_wait \{event = menu_back}
		return
	endif
	if NOT StructureContains Structure = ($<popup_global>) array
		printf qs("\LNo array exists in the popup global structure for song %s, quitting...") s = ($permanent_songlist_props.($current_song).name)
		ui_event_wait \{event = menu_back}
		return
	endif
	CreateScreenElement \{type = DescInterface
		id = popup_video_container
		parent = root_window
		desc = 'metallifacts'
		event_handlers = [
			{
				pad_back
				generic_event_back
			}
		]}
	popup_video_container :SetTags {
		current_num_players = ($current_num_players)
		game_mode = ($game_mode)
		current_level = ($current_level)
		player1_status = ($player1_status)
		player2_status = ($player2_status)
		player3_status = ($player3_status)
		player4_status = ($player4_status)
		song_popup_struct = ($<popup_global>)
	}
	SetPlayerInfo \{1
		bot_play = 1}
	SetPlayerInfo \{2
		bot_play = 1}
	SetPlayerInfo \{3
		bot_play = 1}
	SetPlayerInfo \{4
		bot_play = 1}
	SetPlayerInfo \{1
		difficulty = expert}
	SetPlayerInfo \{2
		difficulty = expert}
	SetPlayerInfo \{3
		difficulty = expert}
	SetPlayerInfo \{3
		double_kick_drum = 1}
	SetPlayerInfo \{4
		difficulty = expert}
	i = 1
	begin
	if (<i> > ($current_num_players))
		parts = {}
		j = 1
		begin
		GetPlayerInfo <j> part
		parts = {<parts> <part>}
		j = (<j> + 1)
		repeat (<i> - 1)
		part = guitar
		if (<part> = guitar)
			if StructureContains Structure = <parts> guitar
				part = Bass
			endif
		endif
		if (<part> = Bass)
			if StructureContains Structure = <parts> Bass
				part = drum
			endif
		endif
		if (<part> = drum)
			if StructureContains Structure = <parts> drum
				part = Vocals
			endif
		endif
		if (<part> = Vocals)
			if StructureContains Structure = <parts> Vocals
				ScriptAssert \{qs("\LThis is bad")}
			endif
		endif
		printstruct <...> channel = what
		SetPlayerInfo <i> part = <part>
		ui_popup_get_random_character player = <i>
		SetPlayerInfo <i> character_id = <character_id>
	endif
	i = (<i> + 1)
	repeat 4
	change \{game_mode = p4_quickplay}
	change \{current_num_players = 4}
	if StructureContains Structure = ($<popup_global>) level
		change current_level = ($<popup_global>.level)
	endif
	popup_video_container :obj_spawnscript \{ui_create_popup_video_spawned}
endscript

script ui_create_popup_video_spawned 
	($default_loading_screen.create)
	menu_complete_transition
	start_song
	SoundBussUnlock \{User_Sfx}
	SetSoundBussParams {User_Sfx = {vol = (($Default_BussSet.User_Sfx.vol) - 100)}}
	SetSoundBussParams {Countoffs = {vol = (($Default_BussSet.Countoffs.vol) - 100)}}
	SoundBussLock \{User_Sfx}
	LaunchEvent \{target = popup_video_container
		type = focus}
	add_user_control_helper \{text = qs("BACK")
		button = red
		z = 100}
	popup_video_container :obj_spawnscript \{ui_popup_video_run}
	($default_loading_screen.destroy)
endscript

script ui_destroy_popup_video 
	if ScreenElementExists \{id = popup_video_container}
		popup_video_container :GetTags
		change current_num_players = <current_num_players>
		change game_mode = <game_mode>
		change current_level = <current_level>
		change player1_status = <player1_status>
		change player2_status = <player2_status>
		change player3_status = <player3_status>
		change player4_status = <player4_status>
		DestroyScreenElement \{id = popup_video_container}
		clean_up_user_control_helpers
	endif
endscript

script ui_deinit_popup_video 
	SoundBussUnlock \{User_Sfx}
	SetSoundBussParams {User_Sfx = {vol = (($Default_BussSet.User_Sfx.vol))}}
	SetSoundBussParams {Countoffs = {vol = (($Default_BussSet.Countoffs.vol))}}
	SoundBussLock \{User_Sfx}
	spawnscriptnow \{kill_gem_scroller}
	PopVideoVenues
endscript

script ui_popup_video_run 
	GetSingleTag \{song_popup_struct}
	array = (<song_popup_struct>.array)
	RemoveParameter \{song_popup_array}
	GetArraySize <array>
	begin
	GetSongTime
	FormatText TextName = time_text qs("%t") t = <songtime>
	SE_SetProps time_text = <time_text>
	if (<array_size> > 0)
		i = 0
		begin
		curr = (<array> [<i>])
		if StructureContains Structure = <curr> text
			if (((<curr>.time) - 2.0) <= <songtime>)
				SE_SetProps \{message_text = qs("\L")}
			endif
		endif
		if ((<curr>.time) <= <songtime>)
			if StructureContains Structure = <curr> clear_text
				SE_SetProps \{message_text = qs("\L")}
			endif
			if StructureContains Structure = <curr> text
				SE_SetProps message_text = (<curr>.text)
			endif
			RemoveArrayElement array = <array> index = <i>
			GetArraySize <array>
			break
		endif
		i = (<i> + 1)
		repeat <array_size>
	else
		break
	endif
	Wait \{1
		gameframe}
	repeat
endscript

script check_if_popup_video_exists 
	RequireParams \{[
			song
		]
		all}
	FormatText checksumname = popup_global '%s_popup_video' s = ($permanent_songlist_props.<song>.name)
	if NOT GlobalExists name = <popup_global>
		return \{false}
	endif
	return \{true}
endscript

script start_popup_video 
	RequireParams \{[
			song
		]
		all}
	change current_song = <song>
	generic_event_choose \{state = uistate_play_song
		data = {
			popup_video = 1
		}}
endscript

script debug_popup_video 
	RequireParams \{[
			song
		]
		all}
	destroy_all_debug_menus
	start_popup_video song = <song> level = load_z_Tushino
endscript

script ui_popup_exit 
	ui_state_pak_load \{pakname = 'gig_posters'}
	generic_event_back
endscript

script ui_popup_get_random_character 
	RequireParams \{[
			player
		]
		all}
	if (<player> > ($current_num_players))
		begin
		save_player = RandomInteger (1.0, 4.0)
		if (<save_player> < ($current_num_players + 1))
			break
		endif
		repeat
	endif
	GetPlayerInfo <save_player> controller
	GetSavegameFromController controller = <controller>
	GetPlayerInfo <player> part
	begin
	if (Random (@ 0 @ 1 @ 2 )= 0)
		if NOT cas_get_random_car savegame = <savegame> controller = <controller>
			cas_get_random_preset_character savegame = <savegame> controller = <controller> part = <part>
		endif
	else
		cas_get_random_preset_character savegame = <savegame> controller = <controller> part = <part>
	endif
	new_character_id = <character_id>
	halt = 1
	i = 1
	begin
	GetPlayerInfo <i> character_id
	if (<character_id> = <new_character_id>)
		halt = 0
		break
	endif
	repeat <player>
	if (<halt> = 1)
		return {character_id = <new_character_id>}
	endif
	repeat
endscript
