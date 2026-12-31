GLOBAL_SHOULD_USE_NET_DEBUGGING = 0
online_lobby_item_text_color = [
	0
	0
	0
	255
]
player_slot_team1 = [
	179
	131
	0
	255
]
player_slot_team2 = [
	17
	65
	132
	255
]
ps3_chat_warning_text = [
	150
	150
	150
	255
]
default_online_warning_pos = (920.0, 380.0)
net_num_player_settings_ack = 0
net_starting_matchmaking = 0
net_block_matchmaking = 0
online_to_setlist_count = 10
net_num_players = 0
num_local_players = 0
controller0_wants_online = 0
controller1_wants_online = 0
controller2_wants_online = 0
controller3_wants_online = 0
gamertag_0 = qs("")
gamertag_1 = qs("")
gamertag_2 = qs("")
gamertag_3 = qs("")
gamertag_4 = qs("")
gamertag_5 = qs("")
gamertag_6 = qs("")
gamertag_7 = qs("")
wii_add_error1 = qs(0x487e301f)
wii_add_error2 = qs(0xbd8bbdc6)
wii_add_error3 = qs(0x186f9d89)
wii_add_error4 = qs(0xfe19d09b)
wii_add_error5 = qs(0x6b57c58a)
net_helper_text_strings = {
	log_out_of_dwc_text = qs(0x5ef73051)
	find_a_game_text = qs("Find other players to play Guitar Hero Metallica with.")
	debug_create_match_text = qs("Jump into the setlist for easy testing.")
	debug_custom_search_text = qs("Find a match with specific settings.")
	game_mode_text = qs("Choose what game mode you would like to play.")
	start_matchmaking_text = qs(0x60416b5a)
	friend_matchmaking_text = qs(0x96e0368a)
	matchmaking_complete_text = qs("Adding players to your session.")
	friends_text = qs(0x5be77a0e)
	friends_menu_text = qs(0x9825552f)
	timer_5_text = qs("COUNT DOWN TO SETLIST 5")
	timer_4_text = qs("COUNT DOWN TO SETLIST 4")
	timer_3_text = qs("COUNT DOWN TO SETLIST 3")
	timer_2_text = qs("COUNT DOWN TO SETLIST 2")
	timer_1_text = qs("COUNT DOWN TO SETLIST 1")
	timer_0_text = qs("COUNT DOWN TO SETLIST 0")
	wii_friends_title = qs(0x54a29d26)
	wii_friends_text = qs(0x539f0aa6)
	DLC_menu_title = qs("MUSIC STORE")
	DLC_menu_text = qs(0x0d79e9c6)
	postgame_play_again_text = qs("Play another song.")
	postgame_party_up_text = qs("Party up to stay together after this match ends.")
	p2_pro_faceoff_text = qs("Play full track against 1 player.")
	p4_pro_faceoff_text = qs("Play with a partner against 2 players.")
	p2_faceoff_text = qs("Alternate parts against 1 player.")
	p2_battle_text = qs("Battle against 1 player.")
	p2_quickplay_text = qs("Play co-op with 1 player.")
	p4_quickplay_text = qs("Join a band and play songs.")
	p8_pro_faceoff_text = qs("Join a band and play a full track against another band.")
	p4_career_text = qs("Career Text")
}
net_helper_text_strings_xen = {
	preferences_text = qs("Edit preferences for Xbox LIVE play.")
	pref_character_text = qs("Select rocker for Xbox LIVE play.")
	pref_difficulty_text = qs("Change difficulty for Xbox LIVE play.")
	pref_lefty_flip_text = qs("Change lefty flip for Xbox LIVE play.")
	pref_venue_text = qs("Select preferred venue for Xbox LIVE play.")
	pref_vocal_style_text = qs("Select vocal highway for Xbox LIVE play.")
	gamer_card_text = qs("Press \m0 to view GAMER CARD.")
	sign_in_text = qs("Press \m0 to Sign In.")
	postgame_quit_text = qs("Move back to the Xbox LIVE lobby.")
	friends_menu_text = qs("Press \m0 to select friend and send game invites.")
	blank_text = qs("")
}
net_helper_text_strings_ps3 = {
	preferences_text = qs("Edit preferences for online play.")
	pref_character_text = qs("Select rocker for online play.")
	pref_difficulty_text = qs("Change difficulty for online play.")
	pref_lefty_flip_text = qs("Change lefty flip for online play.")
	pref_venue_text = qs("Select preferred venue for online play.")
	pref_vocal_style_text = qs("Select vocal highway for online play.")
	gamer_card_text = qs("")
	postgame_quit_text = qs("Move back to the online lobby.")
	friends_menu_text = qs("Press \m0 for invite options.")
}
net_helper_text_strings_wii = {
	preferences_text = qs(0x4a4d2521)
	pref_character_text = qs(0x8461b479)
	pref_difficulty_text = qs(0x3c964571)
	pref_lefty_flip_text = qs(0x2f87392c)
	pref_venue_text = qs(0xb00fe2ca)
	pref_vocal_style_text = qs(0x40f0bdb3)
	gamer_card_text = qs("")
	postgame_quit_text = qs("Move back to the online lobby.")
	log_out_text = qs(0x5ef73051)
	music_store_text = qs(0x4f712e41)
}
has_invite_join_result_callback_completed = 0
need_to_refresh_player_slots = 0
net_no_focus_warning = 0
disconnected_from_host_client = 0
num_matchmaking_tries = 0

script net_spawned_wait_and_set_joinable 
	if NetSessionFunc \{obj = party
			func = is_host}
		Wait \{2
			seconds}
		NetSessionFunc \{obj = party
			func = set_party_joinable
			params = {
				joinable = 1
			}}
	endif
endscript

script create_net_matchmaking_menu 
	frontend_load_soundcheck \{loadingscreen}
	CreateScreenElement \{parent = root_window
		id = OnlineLobbyInterface
		type = DescInterface
		desc = 'online_lobby'
		tags = {
			menu_index = 0
			Menu_items = 0
			slots_index = -1
			slot_items = 0
			player_slots_menu_id = 0
			locked_to_players = 0
			toggle_allowed = 1
		}
		log_out_text = qs("LOG OUT")
		matchmaking_title_text = qs("OPTIONS")}
	AssignAlias id = <id> alias = current_menu_anchor
	current_menu_anchor :obj_spawnscript \{highlight_motion}
	set_focus_color
	set_unfocus_color
	OnlineLobbyInterface :Desc_CheckVersion \{desired = 29
		AssertIf = Mismatch}
	GetActiveControllers
	GetArraySize <active_controllers>
	i = 0
	begin
	if (<active_controllers> [<i>] = 1)
		if NetSessionFunc func = IsControllerInGame params = {controller = <i>}
			restore_save_net_preferences controller_index = <i>
		endif
	endif
	<i> = (<i> + 1)
	repeat <array_size>
	create_matchmaking_menu_and_items
	Wait \{0.5
		seconds}
	create_player_slots_container
	if OnlineLobbyInterface :Desc_ResolveAlias \{name = alias_local_rockers}
		<resolved_id> :Obj_SpawnScriptNow setup_local_rockers
	endif
	spawnscriptnow \{task_menu_default_anim_in
		params = {
			base_name = 'band_hub'
		}}
	if isXenon
		create_signin_container
	endif
	change \{net_no_focus_warning = 0}
	online_lobby_setup_helper_controls
	if GotParam \{accepting_invite}
		create_joining_invite_popup
	else
		if OnlineLobbyInterface :Desc_ResolveAlias \{name = alias_matchmaking_vmenu
				param = vmenu_id}
			AssignAlias id = <vmenu_id> alias = current_menu
			LaunchEvent \{type = focus
				target = current_menu}
		endif
	endif
	change \{mMatchingWindowId = 0}
endscript
default_local_rockers_scale = (0.96999997, 0.9)
local_rockers_off_alpha = 0.3

script setup_local_rockers 
	Obj_GetID
	if <ObjID> :Desc_ResolveAlias name = alias_local_rocker_1
		<resolved_id> :Obj_SpawnScriptNow local_rocker_heartbeat params = {controller = 0}
	endif
	if <ObjID> :Desc_ResolveAlias name = alias_local_rocker_2
		<resolved_id> :Obj_SpawnScriptNow local_rocker_heartbeat params = {controller = 1}
	endif
	if <ObjID> :Desc_ResolveAlias name = alias_local_rocker_3
		<resolved_id> :Obj_SpawnScriptNow local_rocker_heartbeat params = {controller = 2}
	endif
	if <ObjID> :Desc_ResolveAlias name = alias_local_rocker_4
		<resolved_id> :Obj_SpawnScriptNow local_rocker_heartbeat params = {controller = 3}
	endif
	begin
	controller = 0
	begin
	update_local_rocker controller = <controller>
	<controller> = (<controller> + 1)
	repeat 4
	Wait \{1
		second}
	repeat
endscript

script update_local_rocker 
	RequireParams \{[
			controller
		]
		all}
	activate = 1
	box_index = (<controller> + 1)
	if OnlineLobbyInterface :Desc_ResolveAlias \{name = alias_local_rockers
			param = local_rockers}
		FormatText checksumname = local_rocker_alias 'alias_local_rocker_%d' d = <box_index>
		FormatText checksumname = difficulty_texture 'difficulty%d_texture' d = <box_index>
		FormatText checksumname = difficulty_scale 'difficulty%d_scale' d = <box_index>
		FormatText checksumname = character_texture 'character%d_texture' d = <box_index>
		FormatText checksumname = instrument_texture 'instrument%d_texture' d = <box_index>
		if <local_rockers> :Desc_ResolveAlias name = <local_rocker_alias> param = this_local_rocker
			if NetSessionFunc func = IsControllerInGame params = {controller = <controller>}
				<this_local_rocker> :SE_SetProps alpha = 1.0
				get_local_rockers_data device_num = <controller>
				AddParam structure_name = local_rocker_props name = <difficulty_texture> value = <difficulty_icon>
				AddParam structure_name = local_rocker_props name = <difficulty_scale> value = <difficulty_scale_value>
				AddParam structure_name = local_rocker_props name = <character_texture> value = <character_icon>
				AddParam structure_name = local_rocker_props name = <instrument_texture> value = <instrument_icon>
				<local_rockers> :SE_SetProps <local_rocker_props>
			else
				<this_local_rocker> :SE_SetProps alpha = ($local_rockers_off_alpha)
				<this_local_rocker> :SE_SetProps scale = ($default_local_rockers_scale)
			endif
		endif
	endif
endscript

script local_rocker_heartbeat 
	RequireParams \{[
			controller
		]
		all}
	Obj_GetID
	<ObjID> :SE_GetProps scale
	original_scale = <scale>
	high_scale = (<scale> * 1.025)
	begin
	if NetSessionFunc func = IsControllerInGame params = {controller = <controller>}
		begin
		<ObjID> :SE_SetProps scale = <high_scale> time = 0.05
		<ObjID> :SE_WaitProps
		<ObjID> :SE_SetProps scale = <original_scale> time = 0.08
		<ObjID> :SE_WaitProps
		Wait \{0.15
			seconds}
		repeat 2
	endif
	Wait \{0.75
		second}
	repeat
endscript

script get_local_rockers_data 
	RequireParams \{[
			device_num
		]
		all}
	player_num = 1
	index = 1
	begin
	GetPlayerInfo <index> controller
	if (<device_num> = <controller>)
		<player_num> = <index>
		break
	endif
	index = (<index> + 1)
	repeat 4
	get_controller_type controller_index = <device_num>
	instrument_icon = mixer_icon_guitar
	switch (<controller_type>)
		case guitar
		GetPlayerInfo <player_num> part
		if (<part> = Bass)
			instrument_icon = mixer_icon_bass
		else
			instrument_icon = mixer_icon_guitar
		endif
		case drum
		instrument_icon = mixer_icon_drums
		case controller
		instrument_icon = mixer_icon_vox
		case Vocals
		instrument_icon = mixer_icon_vox
	endswitch
	difficulty = ($default_difficulty [<device_num>])
	difficulty_icon = icon_difficulty_expert
	switch (<difficulty>)
		case easy_rhythm
		difficulty_icon = icon_difficulty_beginner
		case easy
		difficulty_icon = icon_difficulty_easy
		case medium
		difficulty_icon = icon_difficulty_medium
		case hard
		difficulty_icon = icon_difficulty_hard
		case expert
		if (<controller_type> = drum)
			GetPlayerInfo <player_num> double_kick_drum
			if (<double_kick_drum> = 1)
				difficulty_icon = setlist_B_db_icon
			else
				difficulty_icon = icon_difficulty_expert
			endif
		else
			difficulty_icon = icon_difficulty_expert
		endif
	endswitch
	get_savegame_from_controller controller = <device_num>
	GetPlayerInfo <player_num> character_id
	get_musician_profile_struct_by_id id = <character_id> savegame = <savegame>
	get_car_photo_icon profile_struct = <profile_struct> savegame = <savegame> character_id = <character_id>
	if (<difficulty_icon> = setlist_B_db_icon)
		difficulty_scale = (1.9, 1.0)
	else
		difficulty_scale = (1.0, 1.0)
	endif
	return difficulty_icon = <difficulty_icon> difficulty_scale_value = <difficulty_scale> instrument_icon = <instrument_icon> character_icon = <icon>
endscript

script online_lobby_setup_helper_controls \{menu_type = left_hand}
	if ScreenElementExists \{id = OnlineLobbyInterface}
		OnlineLobbyInterface :GetTags
		clean_up_user_control_helpers
		if ChecksumEquals a = left_hand b = <menu_type>
			add_user_control_helper \{text = qs("SELECT")
				button = green
				z = 100000}
		elseif ChecksumEquals a = right_hand b = <menu_type>
			if isXenon
				if GotParam \{gamer_card}
					if (<gamer_card> = 1)
						add_user_control_helper \{text = qs("VIEW GAMER CARD")
							button = green
							z = 100000}
					endif
				endif
			endif
		endif
		add_user_control_helper \{text = qs("BACK")
			button = red
			z = 100000}
		GetActiveControllers
		GetArraySize <active_controllers>
		i = 0
		begin
		if (<active_controllers> [<i>] = 1)
			if NetSessionFunc func = IsControllerInGame params = {controller = <i>}
				get_controller_type controller_index = <i>
				if (<controller_type> = guitar)
					add_user_control_helper text = qs("GUITAR/BASS") button = FRET_ORANGE z = 100000 controller = <i> use_guitar_button = 1
					break
				endif
			endif
		endif
		<i> = (<i> + 1)
		repeat <array_size>
		add_user_control_helper \{text = qs(0x6e1a97ed)
			button = Blue
			z = 100000}
	endif
endscript

script online_lobby_animate_in 
	SetSpawnInstanceLimits \{max = 1
		management = kill_oldest}
	Wait \{0.5
		second}
	SoundEvent \{event = Online_Main_Panel_In}
	if ScreenElementExists \{id = OnlineLobbyInterface}
		OnlineLobbyInterface :SE_SetProps \{pos = (0.0, 30.0)
			time = 0.2
			Anim = gentle}
	else
		return
	endif
	Wait \{0.22
		second}
	if ScreenElementExists \{id = OnlineLobbyInterface}
		OnlineLobbyInterface :SE_SetProps \{pos = (0.0, 0.0)
			time = 0.1
			Anim = gentle}
	else
		return
	endif
endscript

script online_lobby_swing 
	SetSpawnInstanceLimits \{max = 1
		management = kill_oldest}
	if (RandomInteger (0.0, 1.0) = 1)
		swing_direction = 1
	else
		swing_direction = -1
	endif
	swing_direction = (<swing_direction> * RandomFloat (0.3, 1.0))
	if ScreenElementExists id = <id>
		<id> :SE_SetProps rot_angle = (<swing_direction> * 2) Anim = gentle time = 0.2
	else
		return
	endif
	Wait \{0.25
		second}
	if ScreenElementExists id = <id>
		<id> :SE_SetProps rot_angle = (<swing_direction> * -1.75) Anim = gentle time = 0.2
	else
		return
	endif
	Wait \{0.25
		second}
	if ScreenElementExists id = <id>
		<id> :SE_SetProps rot_angle = (<swing_direction> * 1.5) Anim = gentle time = 0.2
	else
		return
	endif
	Wait \{0.25
		second}
	if ScreenElementExists id = <id>
		<id> :SE_SetProps rot_angle = (<swing_direction> * -1.25) Anim = gentle time = 0.2
	else
		return
	endif
	Wait \{0.25
		second}
	if ScreenElementExists id = <id>
		<id> :SE_SetProps rot_angle = (<swing_direction> * 1.0) Anim = gentle time = 0.2
	else
		return
	endif
	Wait \{0.25
		second}
	if ScreenElementExists id = <id>
		<id> :SE_SetProps rot_angle = (<swing_direction> * -0.5) Anim = gentle time = 0.2
	else
		return
	endif
	Wait \{0.25
		second}
	if ScreenElementExists id = <id>
		<id> :SE_SetProps rot_angle = (<swing_direction> * 0.25) Anim = gentle time = 0.2
	else
		return
	endif
	Wait \{0.25
		second}
	if ScreenElementExists id = <id>
		<id> :SE_SetProps rot_angle = 0 Anim = gentle time = 0.1
	else
		return
	endif
endscript

script online_lobby_transition_in 
	online_lobby_setup_helper_controls
	SetSpawnInstanceLimits \{max = 1
		management = kill_oldest}
	if NOT GotParam \{no_focus}
		LaunchEvent \{type = focus
			target = current_menu}
	endif
endscript

script online_lobby_transition_out 
	SetSpawnInstanceLimits \{max = 1
		management = kill_oldest}
	menu_transition_out \{menu = current_menu_anchor}
endscript

script destroy_net_matchmaking_menu 
	if ScreenElementExists \{id = OnlineLobbyInterface}
		DestroyScreenElement \{id = OnlineLobbyInterface}
	endif
	if NOT ($mMatchingWindowId = 0)
		if ScreenElementExists \{id = $mMatchingWindowId}
			DestroyScreenElement \{id = $mMatchingWindowId}
		endif
	endif
	KillSpawnedScript \{name = set_net_ui_to_finished_searching}
	generic_ui_destroy
	cleanup_all_photo_assets
endscript

script create_joining_invite_popup 
	printf \{qs("\L---create_joining_invite_popup")}
	if ($has_invite_join_result_callback_completed = 0)
		create_popup_warning_menu \{title = qs("JOINING")
			textblock = {
				text = qs("")
			}
			parent = current_menu
			no_background
			options = [
				{
					func = kill_online_popup
					text = qs("Cancel")
				}
			]}
		CreateScreenElement \{type = SpriteElement
			parent = PopupElement
			texture = load_wheel
			pos = (440.0, 300.0)
			dims = (128.0, 128.0)
			just = [
				center
				center
			]
			z_priority = 520}
		PopupElement :Obj_SpawnScriptNow animate_online_icon params = {id = <id>}
		AssignAlias \{id = pu_warning_vmenu
			alias = current_menu}
	endif
endscript

script cleanup_invite_popup 
	printf \{qs("\L--- cleanup_invite_popup")}
	destroy_popup_warning_menu
	LaunchEvent \{type = focus
		target = current_menu}
endscript

script animate_online_icon 
	begin
	<id> :SE_SetProps rot_angle = 0
	<id> :SE_SetProps rot_angle = 180 time = 0.75
	<id> :SE_WaitProps
	<id> :SE_SetProps rot_angle = 360 time = 0.75
	<id> :SE_WaitProps
	repeat
endscript

script create_online_warning_message title = qs("TEST") message = qs("NO MESSAGE PROVIDED") pos = ($default_online_warning_pos) parent = OnlineLobbyInterface alpha = 1.0
	if NOT ScreenElementExists id = <parent>
		return
	endif
	if ScreenElementExists \{id = online_warning_message_container}
		DestroyScreenElement \{id = online_warning_message_container}
	endif
	GetScreenElementZPriority id = <parent>
	CreateScreenElement {
		type = ContainerElement
		id = online_warning_message_container
		parent = <parent>
		pos = <pos>
		just = [center center]
		z_priority = (<z_priority> + 20)
		alpha = <alpha>
	}
	menu_anchor = <id>
	CreateScreenElement {
		type = SpriteElement
		parent = <menu_anchor>
		texture = popup_small
		dims = (600.0, 335.0)
		just = [center center]
		z_priority = (<z_priority> + 21)
		alpha = 1.0
	}
	CreateScreenElement {
		type = TextBlockElement
		parent = <menu_anchor>
		id = online_warning_message_text
		font = fontgrid_text_a8
		rgba = [149 48 48 255]
		text = <message>
		just = [center center]
		internal_just = [center center]
		internal_scale = 0.7
		z_priority = (<z_priority> + 22)
		dims = (500.0, 280.0)
		single_line = false
		fit_width = wrap
		fit_height = `scale down if larger`
		scale_mode = `per axis`
	}
endscript

script destroy_online_warning_message 
	if ScreenElementExists \{id = online_warning_message_container}
		DestroyScreenElement \{id = online_warning_message_container}
	endif
endscript

script display_online_warning_message \{wait_time = 2.0}
	if ScreenElementExists \{id = online_warning_message_container}
		online_warning_message_container :Obj_SpawnScriptNow online_warning_message_animate params = {wait_time = <wait_time>}
	endif
endscript

script online_warning_message_animate 
	if ScreenElementExists \{id = online_warning_message_container}
		online_warning_message_container :SE_SetProps \{alpha = 1.0
			time = 0.2}
		online_warning_message_container :SE_WaitProps
	endif
	Wait <wait_time> seconds
	if ScreenElementExists \{id = online_warning_message_container}
		online_warning_message_container :SE_SetProps \{alpha = 0.0
			time = 0.2}
		online_warning_message_container :SE_WaitProps
	endif
	destroy_online_warning_message
endscript

script create_ps3_chat_warning_message 
	CreateScreenElement {
		type = TextBlockElement
		parent = OnlineLobbyInterface
		id = ps3_chat_warning_text
		font = fontgrid_text_a6
		rgba = ($ps3_chat_warning_text)
		pos = (870.0, 550.0)
		dims = (515.0, 200.0)
		text = <message>
		just = [center center]
		internal_just = [center center]
		internal_scale = 0.5
		z_priority = 3.1
		single_line = false
		fit_width = wrap
		fit_height = `scale down if larger`
		scale_mode = `per axis`
	}
endscript

script destroy_ps3_chat_warning_message 
	if ScreenElementExists \{id = ps3_chat_warning_text}
		DestroyScreenElement \{id = ps3_chat_warning_text}
	endif
endscript

script create_matchmaking_menu_and_items 
	if OnlineLobbyInterface :Desc_ResolveAlias \{name = alias_matchmaking_vmenu}
		<resolved_id> :SE_SetProps {
			event_handlers = [
				{pad_back leave_net_main_menu params = {id = <resolved_id>}}
				{pad_up net_up_down_action params = {action = up}}
				{pad_down net_up_down_action params = {action = down}}
				{pad_option generic_event_choose params = {state = UIstate_wii_sign_in data = {online = 0 enable_if_online = 1}}}
				{pad_l1 toggle_guitar_part}
			]
		}
		<matchmaking_vmenu_id> = <resolved_id>
		Menu_items = 0
		if NetSessionFunc \{obj = party
				func = is_host}
		else
			focusable = not_focusable
		endif
		OnlineLobbyInterface :Desc_ResolveAlias \{name = alias_start_matchmaking}
		<resolved_id> :SE_SetProps {
			<focusable>
			event_handlers = [
				{focus matchmaking_item_change_focus params = {focus}}
				{unfocus matchmaking_item_change_focus params = {unfocus}}
				{pad_choose online_lobby_pad_choose_wrapper params = {pad_choose_script = start_matchmaking}}
			]
		}
		<resolved_id> :SetTags msg_checksum = find_a_game
		if GotParam \{focusable}
			if (<focusable> = not_focusable)
				ResolveScreenElementId id = [
					{id = <resolved_id>}
					{local_id = text}
				]
				<Menu_items> = (<Menu_items> - 1)
				<resolved_id> :SE_SetProps alpha = 0.5
			endif
		endif
		choose_first_viewable_mode
		NetOptions :Pref_Get \{name = game_modes}
		FormatText TextName = game_mode_text qs("MODE: %d") d = <display_string>
		OnlineLobbyInterface :Desc_ResolveAlias \{name = alias_game_mode}
		gamemode_params = {
			base_text = qs("MODE: ")
			vmenu_id = current_menu
			text_id = <resolved_id>
		}
		<resolved_id> :SE_SetProps {
			<focusable>
			event_handlers = [
				{focus matchmaking_item_change_focus params = {focus}}
				{unfocus matchmaking_item_change_focus params = {unfocus}}
				{pad_choose try_select_gamemode params = {<gamemode_params> title = qs("GAME MODE")}}
			]
		}
		<resolved_id> :SetTags msg_checksum = game_mode
		if GotParam \{focusable}
			if (<focusable> = not_focusable)
				<resolved_id> :SE_SetProps alpha = 0.5
			endif
		endif
		OnlineLobbyInterface :SE_SetProps {
			matchmaking_game_mode_text = <game_mode_text>
		}
		OnlineLobbyInterface :Desc_ResolveAlias \{name = alias_friends}
		<resolved_id> :SE_SetProps {
			<demo_mode_disable>
			event_handlers = [
				{focus matchmaking_item_change_focus params = {focus}}
				{unfocus matchmaking_item_change_focus params = {unfocus}}
				{pad_choose ui_menu_select_sfx}
				{pad_choose net_wii_friends}
			]
		}
		<resolved_id> :SetTags msg_checksum = friends
		OnlineLobbyInterface :Desc_ResolveAlias \{name = alias_preferences}
		<resolved_id> :SE_SetProps {
			event_handlers = [
				{focus matchmaking_item_change_focus params = {focus}}
				{unfocus matchmaking_item_change_focus params = {unfocus}}
				{pad_choose ui_menu_select_sfx}
				{pad_choose start_net_preferences}
			]
		}
		<resolved_id> :SetTags msg_checksum = preferences
		OnlineLobbyInterface :Desc_ResolveAlias \{name = alias_logout}
		<resolved_id> :SE_SetProps {
			event_handlers = [
				{focus matchmaking_item_change_focus params = {focus}}
				{unfocus matchmaking_item_change_focus params = {unfocus}}
				{pad_choose ui_menu_select_sfx}
				{pad_choose log_out_of_dwc}
			]
		}
		<resolved_id> :SetTags msg_checksum = log_out
		<Menu_items> = 0
		GetScreenElementChildren id = <matchmaking_vmenu_id>
		GetArraySize <children>
		j = 0
		begin
		if NOT (<children> [<j>]) :GetSingleTag tag_not_focusable
			<Menu_items> = (<Menu_items> + 1)
		endif
		j = (<j> + 1)
		repeat <array_size>
		OnlineLobbyInterface :SetTags Menu_items = <Menu_items>
		change \{net_starting_matchmaking = 0}
	endif
endscript

script destroy_matchmaking_menu_and_items 
	if ScreenElementExists \{id = matchmaking_vscollingmenu}
		DestroyScreenElement \{id = matchmaking_vscollingmenu}
	endif
endscript

script net_up_down_action 
	RequireParams \{[
			device_num
		]
		all}
	printf qs(0x30bc7ac9) d = <device_num>
	is_controller_online controller_index = <device_num>
	printf qs(0x7f460d52) d = <online>
	if (<online> = 1)
		OnlineLobbyInterface :GetTags
		if NOT GotParam \{action}
			return
		endif
		if NOT ScreenElementExists \{id = current_menu}
			return
		endif
		if NOT ScreenElementExists id = <player_slots_menu_id>
			return
		endif
		generic_menu_up_or_down_sound <action>
		if (<locked_to_players> = 0)
			if IsScreenElementInFocus \{id = current_menu}
				if (<action> = up)
					if (<menu_index> = 0)
						OnlineLobbyInterface :SetTags menu_index = (<Menu_items> - 1)
					else
						OnlineLobbyInterface :SetTags menu_index = (<menu_index> - 1)
					endif
				elseif (<action> = down)
					if (<menu_index> = (<Menu_items> - 1))
						OnlineLobbyInterface :SetTags \{menu_index = 0}
					else
						OnlineLobbyInterface :SetTags menu_index = (<menu_index> + 1)
					endif
				endif
			elseif IsScreenElementInFocus id = <player_slots_menu_id>
				printf qs(0xd99e91f0) d = <slots_index> s = <slot_items>
				if (<action> = up)
					if (<slots_index> = 0)
						if (<Menu_items> > 0)
							LaunchEvent type = unfocus target = <player_slots_menu_id>
							online_lobby_setup_helper_controls
							LaunchEvent type = focus target = current_menu data = {child_index = (<Menu_items> - 1)}
							OnlineLobbyInterface :SetTags \{slots_index = -1}
							OnlineLobbyInterface :SetTags menu_index = (<Menu_items> - 1)
						else
							OnlineLobbyInterface :SetTags slots_index = (<slots_items> - 1)
						endif
					else
						if (<slots_index> = -1)
							<slots_index> = 1
						endif
						OnlineLobbyInterface :SetTags slots_index = (<slots_index> - 1)
					endif
				elseif (<action> = down)
					if (<slots_index> = (<slot_items> - 1))
						if (<Menu_items> > 0)
							LaunchEvent type = unfocus target = <player_slots_menu_id>
							online_lobby_setup_helper_controls
							LaunchEvent \{type = focus
								target = current_menu
								data = {
									child_index = 0
								}}
							OnlineLobbyInterface :SetTags \{slots_index = -1}
							OnlineLobbyInterface :SetTags \{menu_index = 0}
						else
							OnlineLobbyInterface :SetTags slots_index = (<slots_items> - 1)
						endif
					else
						if (<slots_index> = -1)
							<slots_index> = 0
						endif
						OnlineLobbyInterface :SetTags slots_index = (<slots_index> + 1)
					endif
				endif
			endif
		endif
	else
		generic_menu_up_or_down_sound <action>
	endif
endscript

script choose_first_viewable_mode 
	NetOptions :Pref_GetStruct \{name = game_modes}
	is_gamemode_visible search_mode = (<pref_struct>.checksum)
	if (<item_is_visible>)
		return
	endif
	is_gamemode_visible search_mode = (<pref_struct>.search_chk)
	if (<item_is_visible>)
		return
	endif
	printf \{qs(0x6f72e635)}
	printstruct <...>
	NetOptions :Pref_Size \{name = game_modes}
	i = 0
	begin
	NetOptions :Pref_GetStruct name = game_modes index = <i>
	is_gamemode_visible search_mode = (<pref_struct>.checksum)
	if (<item_is_visible>)
		printf qs(0x423370a0) d = <i>
		NetOptions :Pref_Choose name = game_modes index = <i>
		return
	endif
	<i> = (<i> + 1)
	repeat <size>
endscript

script is_gamemode_visible 
	RequireParams \{[
			search_mode
		]
		all}
	<returnValue> = 0
	get_visible_game_modes
	if ArrayContains array = <modes> contains = <search_mode>
		<returnValue> = 1
	endif
	return item_is_visible = <returnValue>
endscript

script get_visible_game_modes 
	GetActiveControllers
	GetArraySize <active_controllers>
	controller_index = 0
	num_players = 0
	available_modes = []
	begin
	if (<active_controllers> [<controller_index>] = 1)
		if CheckForSignIn controller_index = <controller_index>
			num_players = (<num_players> + 1)
		endif
	endif
	<controller_index> = (<controller_index> + 1)
	repeat <array_size>
	change num_local_players = <num_players>
	printf \{qs(0xcbebbfc5)}
	printf ($num_local_players)
	available_modes = [
		p2_pro_faceoff
		p4_pro_faceoff
		p2_faceoff
		p2_battle
		p2_coop
		p4_quickplay
		p8_pro_faceoff
	]
	return modes = <available_modes>
endscript

script try_select_gamemode 
	RequireParams \{[
			device_num
			title
		]
		all}
	if (<device_num> = $primary_controller)
		ui_menu_select_sfx
		create_gamemode_submenu <...>
	else
		menu_scroll_end_sound
	endif
endscript

script create_gamemode_submenu \{title = qs("NONE")}
	Obj_GetID
	LaunchEvent \{type = unfocus
		target = current_menu}
	<ObjID> :SE_GetProps
	GetScreenElementPosition id = <ObjID> absolute
	adjust_highlight_z z_pri = (<z_priority> + 3)
	CreateScreenElement {
		type = DescInterface
		parent = OnlineLobbyInterface
		desc = 'online_lobby_submenu'
		pos = <screenelementpos>
		id = OnlineSubMenuInterface
		exclusive_device = <device_num>
		z_priority = (<z_priority> + 1)
		tags = {
			menu_index = 0
			Menu_items = 0
			player_num = <info_index>
			exit_script = <exit_script>
			scrollbar_id = null
		}
	}
	OnlineSubMenuInterface :SE_SetProps \{title_text = qs("GAME MODE")}
	create_submenu_fade submenu_z = (<z_priority> + 1) fade_id = game_mode_submenu_fade
	if OnlineSubMenuInterface :Desc_ResolveAlias \{name = alias_online_lobby_scrollbar
			param = scrollbar_id}
		OnlineSubMenuInterface :SetTags scrollbar_id = <scrollbar_id>
	endif
	if OnlineSubMenuInterface :Desc_ResolveAlias \{name = alias_popup_vmenu
			param = popup_vmenu}
		<popup_vmenu> :SE_SetProps {
			event_handlers = [
				{pad_back generic_menu_pad_back_sound}
				{pad_back destroy_gamemode_submenu params = {container_id = OnlineSubMenuInterface vmenu_id = <popup_vmenu>}}
				{pad_up generic_menu_up_or_down_sound}
				{pad_up online_lobby_submenu_up}
				{pad_down generic_menu_up_or_down_sound}
				{pad_down online_lobby_submenu_down}
			]
		}
		NetOptions :Pref_GetStruct \{name = game_modes}
		if GotParam \{pref_struct}
			<checksum> = (<pref_struct>.search_chk)
		endif
		<current_index> = 0
		NetOptions :Pref_Size \{name = game_modes}
		i = 0
		<menu_index> = 0
		<item_is_visible> = 1
		begin
		NetOptions :Pref_GetStruct name = game_modes index = <i>
		if StructureContains Structure = <pref_struct> func
			(<pref_struct>.func) search_mode = (<pref_struct>.search_chk)
		endif
		if (<item_is_visible>)
			if (<checksum> = <pref_struct>.search_chk)
				<current_index> = <menu_index>
			endif
			add_game_mode_item_to_submenu {
				vmenu_id = <popup_vmenu>
				GameMode_text = (<pref_struct>.name)
				choose_script_params = {
					base_text = <base_text>
					text = (<pref_struct>.name)
					text_id = <text_id>
					mode_checksum = (<pref_struct>.checksum)
					container_id = OnlineSubMenuInterface
					vmenu_id = <subvmenu_id>
					parent_id = <vmenu_id>
				}
			}
			if GotParam \{id}
				<id> :SetTags msg_checksum = (<pref_struct>.checksum)
			endif
			<menu_index> = (<menu_index> + 1)
		endif
		i = (<i> + 1)
		repeat <size>
		if ScreenElementExists id = <scrollbar_id>
			OnlineSubMenuInterface :GetTags
			scroll_increment = (175 / (<Menu_items> -1))
			<scrollbar_id> :SetTags scroll_increment = <scroll_increment>
			<scrollbar_id> :SE_SetProps scrollbar_thumb_pos = ((0.0, 1.0) * (<scroll_increment> * <current_index>))
		endif
		OnlineSubMenuInterface :SetTags menu_index = <current_index>
	endif
	clean_up_user_control_helpers
	menu_finish
	if GotParam \{title}
		switch <title>
			case qs("GAME MODE")
			SoundEvent \{event = Online_Panel_In}
		endswitch
	endif
	OnlineSubMenuInterface :Obj_SpawnScriptNow animate_submenu_transition params = {direction = in id = OnlineSubMenuInterface focus_id = <popup_vmenu> focus_index = <current_index>}
endscript

script destroy_gamemode_submenu 
	turn_off_highlight
	if NOT ((GotParam container_id) || (GotParam vmenu_id) || (GotParam parent_id))
		return
	endif
	if ScreenElementExists id = <vmenu_id>
		LaunchEvent type = unfocus target = <vmenu_id>
	endif
	if ScreenElementExists \{id = OnlineSubMenuInterface}
		animate_submenu_transition \{id = OnlineSubMenuInterface
			direction = out}
		DestroyScreenElement \{id = OnlineSubMenuInterface}
		online_lobby_transition_in
	endif
	destroy_submenu_fade \{fade_id = game_mode_submenu_fade}
	adjust_highlight_z \{z_pri = 2}
endscript

script create_submenu_fade 
	RequireParams \{[
			submenu_z
			fade_id
		]}
	destroy_submenu_fade fade_id = <fade_id>
	if ScreenElementExists \{id = OnlineLobbyInterface}
		CreateScreenElement {
			type = SpriteElement
			id = <fade_id>
			parent = root_window
			pos_anchor = [left top]
			just = [left top]
			rgba = [0 0 0 255]
			pos = (0.0, 0.0)
			dims = (1500.0, 1000.0)
			alpha = 0.4
			z_priority = (<submenu_z> - 0.01)
			tags = [debug_me]
		}
	endif
endscript

script destroy_submenu_fade 
	RequireParams \{[
			fade_id
		]}
	if ScreenElementExists id = <fade_id>
		DestroyScreenElement id = <fade_id>
	endif
endscript

script select_gamemode 
	if GotParam \{text_id}
		if ScreenElementExists id = <text_id>
			FormatText TextName = new_string qs("%s%d") s = <base_text> d = <text>
			SetScreenElementProps id = <text_id> text = <new_string>
			NetOptions :Pref_Choose name = game_modes checksum = <mode_checksum>
		endif
	endif
	destroy_gamemode_submenu container_id = <container_id> vmenu_id = <vmenu_id>
endscript

script online_lobby_submenu_up 
	if ScreenElementExists \{id = OnlineSubMenuInterface}
		OnlineSubMenuInterface :GetTags
		if (<menu_index> = 0)
			OnlineSubMenuInterface :SetTags menu_index = (<Menu_items> - 1)
			if ScreenElementExists id = <scrollbar_id>
				<scrollbar_id> :SE_SetProps scrollbar_thumb_pos = (0.0, 175.0)
			endif
		else
			OnlineSubMenuInterface :SetTags menu_index = (<menu_index> - 1)
			if ScreenElementExists id = <scrollbar_id>
				<scrollbar_id> :GetTags
				pos = ((0.0, -1.0) * <scroll_increment>)
				<scrollbar_id> :SE_SetProps scrollbar_thumb_pos = {<pos> relative}
			endif
		endif
	endif
endscript

script online_lobby_submenu_down 
	if ScreenElementExists \{id = OnlineSubMenuInterface}
		OnlineSubMenuInterface :GetTags
		if ((<menu_index> + 1) = <Menu_items>)
			OnlineSubMenuInterface :SetTags \{menu_index = 0}
			if ScreenElementExists id = <scrollbar_id>
				<scrollbar_id> :SE_SetProps scrollbar_thumb_pos = (0.0, 0.0)
			endif
		else
			OnlineSubMenuInterface :SetTags menu_index = (<menu_index> + 1)
			if ScreenElementExists id = <scrollbar_id>
				<scrollbar_id> :GetTags
				pos = ((0.0, 1.0) * (<scroll_increment>))
				<scrollbar_id> :SE_SetProps scrollbar_thumb_pos = {<pos> relative}
			endif
		endif
	endif
endscript

script add_game_mode_item_to_submenu 
	RequireParams \{[
			vmenu_id
		]
		all}
	<vmenu_id> :SE_GetProps
	z_priority = (<z_priority> + 5)
	CreateScreenElement {
		type = TextBlockElement
		parent = <vmenu_id>
		dims = (320.0, 44.0)
		font = fontgrid_text_a8
		rgba = ($online_lobby_item_text_color)
		text = <GameMode_text>
		just = [left center]
		z_priority = <z_priority>
		fit_width = `scale each line if larger`
		fit_height = `scale down if larger`
		scale_mode = `per axis`
		event_handlers = [
			{focus matchmaking_item_change_focus params = {focus}}
			{unfocus matchmaking_item_change_focus params = {unfocus}}
			{pad_choose ui_menu_select_sfx}
			{pad_choose select_gamemode params = <choose_script_params>}
		]
	}
	if ScreenElementExists \{id = OnlineSubMenuInterface}
		OnlineSubMenuInterface :GetTags
		OnlineSubMenuInterface :SetTags Menu_items = (<Menu_items> + 1)
	endif
endscript

script matchmaking_item_change_focus 
	Obj_GetID
	<ObjID> :GetTags
	if GotParam \{focus}
		if GotParam \{msg_checksum}
			set_net_dialog_message msg_checksum = <msg_checksum>
		endif
		mainmenu_focus
	elseif GotParam \{unfocus}
		mainmenu_unfocus
	endif
endscript

script set_net_dialog_message 
	if NOT GotParam \{msg_checksum}
		return
	endif
	if isXenon
		plat_helper_strings = net_helper_text_strings_xen
	elseif IsPs3
		plat_helper_strings = net_helper_text_strings_ps3
	elseif IsNgc
		plat_helper_strings = net_helper_text_strings_wii
	endif
	AppendSuffixToChecksum Base = <msg_checksum> SuffixString = '_text'
	if StructureContains Structure = ($<plat_helper_strings>) <appended_id>
		if ScreenElementExists \{id = OnlineLobbyInterface}
			OnlineLobbyInterface :SE_SetProps net_info_text = ($<plat_helper_strings>.<appended_id>)
		endif
	elseif StructureContains Structure = ($net_helper_text_strings) <appended_id>
		if ScreenElementExists \{id = OnlineLobbyInterface}
			OnlineLobbyInterface :SE_SetProps net_info_text = ($net_helper_text_strings.<appended_id>)
		endif
	endif
endscript

script matchmaking_submenu_item_change_focus 
	Obj_GetID
	<ObjID> :GetTags
	ResolveScreenElementId id = [
		{id = <ObjID>}
		{local_id = text}
	]
	if GotParam \{focus}
		if GotParam \{msg_checksum}
			set_submenu_helper_text msg_checksum = <msg_checksum>
		endif
		retail_menu_focus id = <resolved_id>
	elseif GotParam \{unfocus}
		retail_menu_unfocus id = <resolved_id>
	endif
endscript

script set_submenu_helper_text 
	if NOT GotParam \{msg_checksum}
		return
	endif
	if isXenon
		plat_helper_strings = net_helper_text_strings_xen
	elseif IsPs3
		plat_helper_strings = net_helper_text_strings_ps3
	elseif IsNgc
		plat_helper_strings = net_helper_text_strings_wii
	endif
	AppendSuffixToChecksum Base = <msg_checksum> SuffixString = '_text'
	if StructureContains Structure = ($<plat_helper_strings>) <appended_id>
		if ScreenElementExists \{id = OnlineSubMenuInterface}
			OnlineSubMenuInterface :SE_SetProps info_text = ($<plat_helper_strings>.<appended_id>)
		endif
	elseif StructureContains Structure = ($net_helper_text_strings) <appended_id>
		if ScreenElementExists \{id = OnlineSubMenuInterface}
			OnlineSubMenuInterface :SE_SetProps info_text = ($net_helper_text_strings.<appended_id>)
		endif
	endif
endscript

script create_player_slots_container 
	if OnlineLobbyInterface :Desc_ResolveAlias \{name = alias_online_lobby_right_side}
		if <resolved_id> :Desc_ResolveAlias name = alias_player_slots_menu
			<player_slots_menu_id> = <resolved_id>
			OnlineLobbyInterface :SetTags player_slots_menu_id = <player_slots_menu_id>
			if IsPs3
				new_event_handlers = [
					{pad_back leave_net_main_menu params = {id = <player_slots_menu_id>}}
					{pad_up net_up_down_action params = {action = up}}
					{pad_down net_up_down_action params = {action = down}}
					{pad_option2 ps3_display_invites_received}
					{pad_l1 toggle_guitar_part}
				]
			else
				new_event_handlers = [
					{pad_back leave_net_main_menu params = {id = <player_slots_menu_id>}}
					{pad_up net_up_down_action params = {action = up}}
					{pad_down net_up_down_action params = {action = down}}
					{pad_l1 toggle_guitar_part}
				]
			endif
			<player_slots_menu_id> :SE_SetProps {
				event_handlers = <new_event_handlers>
			}
			<player_slots_menu_id> :SetTags {
				num_players_in_session = 0
				safe_to_refresh_player_slots = 1
				all_players_checksum = [
					empty
					empty
					empty
					empty
					empty
					empty
					empty
					empty
				]
				local_controllers = [
					unplugged
					unplugged
					unplugged
					unplugged
					unplugged
					unplugged
					unplugged
				]
			}
			<player_slots_menu_id> :Obj_SpawnScriptLater update_player_slots_ui
		endif
	endif
endscript

script create_player_slots_ui 
	OnlineLobbyInterface :GetTags
	<player_slots_menu_id> :GetTags
	GetArraySize \{all_players_checksum}
	count = 0
	begin
	if (<all_players_checksum> [<count>] = local_signed_in)
		add_player_slot_to_menu index = <count> player_type = local
	elseif (<all_players_checksum> [<count>] = remote)
		add_player_slot_to_menu index = <count> player_type = remote
	elseif (<all_players_checksum> [<count>] = local_not_signed_in)
		get_ui_slot_corresponding_controller target_ui_slot = <count>
		add_player_slot_to_menu index = <count> player_type = not_signed_in controller = <controller>
	endif
	count = (<count> + 1)
	repeat <array_size>
endscript

script destroy_player_slots_ui 
	OnlineLobbyInterface :GetTags
	if ScreenElementExists id = <player_slots_menu_id>
		DestroyScreenElement id = <player_slots_menu_id> preserve_parent
	endif
	OnlineLobbyInterface :SetTags \{slot_items = 0}
endscript

script refresh_player_slots_ui 
	printscriptinfo \{'---refresh_player_slots_ui'}
	if ScreenElementExists \{id = OnlineLobbyInterface}
		OnlineLobbyInterface :GetTags
		begin
		<player_slots_menu_id> :GetTags
		if (<safe_to_refresh_player_slots> = 1)
			break
		endif
		Wait \{1
			frame}
		repeat
		<player_slots_menu_id> :SetTags safe_to_refresh_player_slots = 0
		OnlineLobbyInterface :GetTags
		LaunchEvent type = unfocus target = <player_slots_menu_id>
		if (<slots_index> != -1)
			target_slots_index = <slots_index>
		endif
		destroy_player_slots_ui
		create_player_slots_ui
		update_signed_in_controllers
		if IsScreenElementInFocus \{id = current_menu}
			online_lobby_setup_helper_controls
		endif
		if GotParam \{target_slots_index}
			OnlineLobbyInterface :GetTags
			if (<slot_items> = 0)
				OnlineLobbyInterface :SetTags \{menu_index = 0}
				LaunchEvent \{type = focus
					target = current_menu
					data = {
						child_index = 0
					}}
			else
				if ((<target_slots_index> + 1) > <slot_items>)
					OnlineLobbyInterface :SetTags \{slots_index = 0}
					LaunchEvent type = focus target = <player_slots_menu_id> data = {child_index = 0}
				else
					OnlineLobbyInterface :SetTags slots_index = <target_slots_index>
					LaunchEvent type = focus target = <player_slots_menu_id> data = {child_index = <target_slots_index>}
				endif
			endif
		endif
		<player_slots_menu_id> :SetTags safe_to_refresh_player_slots = 1
	endif
endscript

script player_slot_change_focus 
	Obj_GetID
	<ObjID> :GetTags
	if GotParam \{focus}
		adjust_highlight_z \{z_pri = 3}
		if GotParam \{msg_checksum}
			set_net_dialog_message msg_checksum = <msg_checksum>
		endif
		if GotParam \{view_gamer_card}
		endif
		mainmenu_focus
	elseif GotParam \{unfocus}
		adjust_highlight_z \{z_pri = 2}
		mainmenu_unfocus
	endif
endscript

script add_player_slot_to_menu 
	keep_sign_in_button = 0
	cash_icon_alpha = 0
	cash_icon_id = cash_milestone_icon_002
	cash_text = qs("")
	if (<player_type> = not_signed_in)
		name = qs("TO SIGN IN")
		get_controller_type controller_index = <controller>
		FormatText checksumname = controller_texture 'Logo_%d_GrayScale' d = ($Controller_Lookup_Table.<controller_type>)
		<keep_sign_in_button> = 1
		<cash_text> = qs("")
	elseif (<player_type> = local || <player_type> = remote)
		FormatText checksumname = gamertag 'gamertag_%d' d = <index>
		FormatText checksumname = player_status 'player%d_status' d = (<index> + 1)
		xuid = [0 0]
		SetArrayElement ArrayName = xuid index = 0 newvalue = ($<player_status>.net_id_first)
		SetArrayElement ArrayName = xuid index = 1 newvalue = ($<player_status>.net_id_second)
		sign_in_button_alpha = 0
		if (<player_type> = remote)
			name = $<gamertag>
			FormatText checksumname = controller_texture 'Logo_%d_GrayScale' d = ($Controller_Lookup_Table.($<player_status>.part))
			cash_get_info_from_earnings earnings = (($<player_status>.career_earnings))
			FormatText TextName = cash_text qs("\L%d") d = <rank>
			<cash_icon_alpha> = 1
		else
			if NOT NetSessionFunc func = IsControllerInGame params = {controller = ($<player_status>.controller)}
				name = qs("TO JOIN GAME")
				<keep_sign_in_button> = 1
			else
				NetSessionFunc obj = match func = get_gamertag params = {controller = ($<player_status>.controller)}
				change globalname = <gamertag> newvalue = <name>
				cash_ranks_get_icon_id player = (<index> + 1)
				cash_ranks_get_rank player = (<index> + 1)
				FormatText TextName = cash_text qs("\L%d") d = <rank>
				<cash_icon_alpha> = 1
				<keep_sign_in_button> = 0
			endif
			if ($net_starting_matchmaking = 0)
				get_controller_type controller_index = ($<player_status>.controller)
				FormatText checksumname = controller_texture 'Logo_%d_GrayScale' d = ($Controller_Lookup_Table.<controller_type>)
				if (<controller_type> = guitar)
					FormatText checksumname = controller_texture 'Logo_%d_GrayScale' d = ($Controller_Lookup_Table.($<player_status>.part))
				endif
			else
				FormatText checksumname = controller_texture 'Logo_%d_GrayScale' d = ($Controller_Lookup_Table.($<player_status>.part))
			endif
		endif
	endif
	<view_gamer_card> = 0
	if isXenon
		if GotParam \{xuid}
			if (<keep_sign_in_button> = 0)
				<view_gamer_card> = 1
			endif
		endif
	endif
	OnlineLobbyInterface :GetTags
	CreateScreenElement {
		type = DescInterface
		desc = 'online_lobby_player_slot'
		parent = <player_slots_menu_id>
		auto_dims = false
		dims = (450.0, 55.0)
		event_handlers = [
			{focus player_slot_change_focus params = {focus view_gamer_card = <view_gamer_card>}}
			{unfocus player_slot_change_focus params = {unfocus}}
		]
	}
	<id> :SE_SetProps {
		player_slot_name_text = <name>
		player_instrument_logo_texture = <controller_texture>
		cash_icon_texture = <cash_icon_id>
		cash_rank_text = <cash_text>
		cash_icon_alpha = <cash_icon_alpha>
	}
	if GotParam \{controller}
		if ((<controller> >= 0) || (<controller> < 4))
			if <id> :Desc_ResolveAlias name = alias_sign_in_button param = signin_id
				<signin_id> :SetProps {
					metaRemapEnableAuto = false
					metaRemapDeviceToUse = <controller>
				}
			endif
		endif
	endif
	if (<keep_sign_in_button> = 0)
		if <id> :Desc_ResolveAlias name = alias_sign_in_button param = signin_id
			<signin_id> :Die
		endif
		if isXenon
			FormatText checksumname = player_status 'player%d_status' d = (<index> + 1)
			if (<player_type> = remote)
				<id> :Obj_SpawnScriptLater update_headset_status params = {obj_id = <id> uid = <xuid>}
			elseif NOT NetSessionFunc func = XenonIsGuest params = {controller_index = ($<player_status>.controller)}
				<id> :Obj_SpawnScriptLater update_headset_status params = {obj_id = <id> uid = <xuid>}
			endif
		endif
	else
		if (<player_type> = not_signed_in)
			get_controller_type controller_index = <controller>
			if ((<controller_type> = controller) || (<controller_type> = Vocals))
				if <id> :Desc_ResolveAlias name = alias_sign_in_button param = signin_id
					<signin_id> :SE_SetProps text = qs("\L\bi")
				endif
			else
				if <id> :Desc_ResolveAlias name = alias_sign_in_button param = signin_id
					<signin_id> :SE_SetProps text = qs("\L\b7")
				endif
			endif
		endif
	endif
	if isXenon
		if GotParam \{xuid}
			if (<keep_sign_in_button> = 0)
				<id> :SE_SetProps event_handlers = [{pad_choose ui_menu_select_sfx}
					{pad_choose menu_show_gamercard_from_netid params = {net_id = <xuid>}}
				]
			else
				<id> :SE_SetProps event_handlers = [{pad_choose menu_scroll_end_sound}]
			endif
		else
			<id> :SE_SetProps event_handlers = [{pad_choose menu_scroll_end_sound}]
		endif
		if (<player_type> = not_signed_in)
			<id> :SetTags msg_checksum = sign_in
		elseif (<player_type> = remote)
			<id> :SetTags msg_checksum = gamer_card
		elseif NetSessionFunc func = IsControllerInGame params = {controller = <controller>}
			<id> :SetTags msg_checksum = gamer_card
		else
			<id> :SetTags msg_checksum = Blank
		endif
	else
		<id> :SE_SetProps event_handlers = [{pad_choose menu_scroll_end_sound}]
	endif
	OnlineLobbyInterface :GetTags
	OnlineLobbyInterface :SetTags slot_items = (<slot_items> + 1)
endscript

script update_headset_status 
	headset_icon_alpha = 0
	has_headset = 0
	is_talking = 0
	begin
	<has_headset> = 0
	<is_talking> = 0
	if (NetSessionFunc obj = voice func = hasheadset params = {player_xuid = <uid>})
		<has_headset> = 1
	endif
	if (<has_headset> = 1)
		if (NetSessionFunc obj = voice func = IsTalking params = {player_xuid = <uid>})
			<is_talking> = 1
		endif
		if (<is_talking> = 1)
			headset_icon_alpha = 1.0
		else
			headset_icon_alpha = 0.5
		endif
	else
		headset_icon_alpha = 0
	endif
	if ScreenElementExists id = <obj_id>
		<obj_id> :SE_SetProps headset_icon_alpha = <headset_icon_alpha>
	endif
	Wait \{1.0
		second}
	repeat
endscript

script update_player_slots_ui 
	begin
	get_active_local_controllers
	get_signin_status_local_controllers
	get_controller_type_local_controllers
	change \{net_block_matchmaking = 0}
	if ($need_to_refresh_player_slots = 1)
		refresh_player_slots_ui
		change \{need_to_refresh_player_slots = 0}
	endif
	Wait \{0.1
		seconds}
	repeat
endscript

script get_active_local_controllers 
	GetActiveControllers
	GetArraySize <active_controllers>
	controller_index = 0
	begin
	if (<active_controllers> [<controller_index>] = 1)
		check_for_local_controller_change controller_index = <controller_index> state = active
		if (<change>)
			add_remove_player_to_net_ui action = Add index = <controller_index> player_type = local_not_signed_in
		endif
	endif
	if (<active_controllers> [<controller_index>] = 0)
		check_for_local_controller_change controller_index = <controller_index> state = inactive
		if CheckForSignIn controller_index = <controller_index>
			NetSessionFunc func = RemoveController params = {controller = <controller_index>}
		endif
		if (<change>)
			if NOT CheckForSignIn controller_index = <controller_index>
				get_controller_corresponding_ui_slot controller = <controller_index>
				add_remove_player_to_net_ui action = remove ui_slot = <ui_slot> index = <controller_index> player_type = local_not_signed_in
			endif
		endif
	endif
	<controller_index> = (<controller_index> + 1)
	repeat <array_size>
endscript

script get_signin_status_local_controllers 
	if OnlineLobbyInterface :Desc_ResolveAlias \{name = alias_online_lobby_right_side}
		if <resolved_id> :Desc_ResolveAlias name = alias_player_slots_menu
			<resolved_id> :GetTags
			GetArraySize <local_controllers>
			controller_index = 0
			begin
			if NOT (<local_controllers> [<controller_index>] = unplugged)
				if CheckForSignIn controller_index = <controller_index>
					check_for_signin_signin_change controller_index = <controller_index> state = signed_in
					if (<change>)
						add_remove_player_to_net_ui action = replace index = <controller_index> player_type = local_signed_in
					endif
				else
					check_for_signin_signin_change controller_index = <controller_index> state = signed_out
					if (<change>)
						NetSessionFunc func = RemoveController params = {controller = <controller_index>}
						add_remove_player_to_net_ui action = replace index = <controller_index> player_type = local_not_signed_in
					endif
				endif
			endif
			controller_index = (<controller_index> + 1)
			repeat <array_size>
		endif
	endif
endscript

script get_controller_type_local_controllers 
	if OnlineLobbyInterface :Desc_ResolveAlias \{name = alias_player_slots_vmenu}
		<resolved_id> :GetTags
		GetArraySize <local_controllers>
		controller_index = 0
		begin
		if NOT (<local_controllers> [<controller_index>] = unplugged)
			if CheckForSignIn controller_index = <controller_index>
				check_for_controller_change controller_index = <controller_index>
				if (<change>)
					add_remove_player_to_net_ui action = replace index = <controller_index> player_type = local_signed_in
				endif
			else
				check_for_controller_change controller_index = <controller_index>
				if (<change>)
					NetSessionFunc func = RemoveController params = {controller = <controller_index>}
					add_remove_player_to_net_ui action = replace index = <controller_index> player_type = local_not_signed_in
				endif
			endif
		endif
		controller_index = (<controller_index> + 1)
		repeat <array_size>
	endif
endscript

script poll_for_controller_change_and_disconnect 
	begin
	if NOT NetSessionFunc \{obj = session
			func = is_matchmaking_active}
		printf \{qs("\LScript detected matchmaking finished!")}
		break
	endif
	if check_for_any_controller_change
		break
	endif
	Wait \{0.1
		second}
	repeat
	spawnscriptnow \{ensure_cancel_start_matchmaking}
endscript

script ensure_cancel_start_matchmaking 
	begin
	if NOT NetSessionFunc \{obj = session
			func = is_matchmaking_active}
		printf \{qs("\LScript detected matchmaking finished!")}
		break
	endif
	if ScriptIsRunning \{cancel_start_matchmaking}
		break
	endif
	if cancel_start_matchmaking \{auto_cancel}
		break
	endif
	Wait \{0.1
		seconds}
	repeat
endscript

script check_for_any_controller_change 
	if OnlineLobbyInterface :Desc_ResolveAlias \{name = alias_player_slots_vmenu}
		<resolved_id> :GetTags
		GetActiveControllers
		GetArraySize <local_controllers>
		controller_index = 0
		begin
		if NOT (<local_controllers> [<controller_index>] = unplugged)
			if CheckForSignIn controller_index = <controller_index>
				check_for_controller_change controller_index = <controller_index>
				if (<change> = 1)
					return \{true}
				endif
				if (<active_controllers> [<controller_index>] = 0)
					return \{true}
				endif
			endif
		endif
		controller_index = (<controller_index> + 1)
		repeat <array_size>
	endif
endscript

script is_net_player_in_struct 
	info_index = 1
	begin
	GetPlayerInfo <info_index> net_id_first
	GetPlayerInfo <info_index> net_id_second
	GetPlayerInfo <info_index> controller
	if ((<net_id_first> = <user_id_first>) && (<net_id_second> = <user_id_second>))
		if (<controller> = <controller_index>)
			return player_in_struct = 1 info_index = <info_index>
		endif
	endif
	info_index = (<info_index> + 1)
	repeat 8
	return \{player_in_struct = 0}
endscript

script restore_save_net_preferences 
	printf \{qs("\L--- restore_save_net_preferences")}
	RequireParams \{[
			controller_index
		]
		all}
	get_savegame_from_controller controller = <controller_index>
	found = 0
	index = 1
	begin
	GetPlayerInfo <index> is_local_client
	if (<is_local_client> = 1)
		GetPlayerInfo <index> controller
		if (<controller_index> = <controller>)
			load_settings = 0
			if isXenon
				<load_settings> = 1
			elseif (<controller_index> = $primary_controller)
				<load_settings> = 1
			endif
			if (<load_settings> = 1)
				GetGlobalTags savegame = <savegame> user_options param = lefty_flip_save
				GetGlobalTags savegame = <savegame> user_options param = vocals_highway_view_save
				SetPlayerInfo <index> vocals_highway_view = <vocals_highway_view_save>
				SetPlayerInfo <index> lefty_flip = <lefty_flip_save>
				SetPlayerInfo <index> lefthanded_gems = <lefty_flip_save>
				SetPlayerInfo <index> lefthanded_button_ups = <lefty_flip_save>
				SetPlayerInfo <index> lefthanded_button_ups_flip_save = <lefty_flip_save>
				SetPlayerInfo <index> lefthanded_gems_flip_save = <lefty_flip_save>
				SetPlayerInfo <index> difficulty = ($default_difficulty [<controller_index>])
			endif
			get_controller_part controller = <controller_index>
			get_last_band_character_recorded player = <index> part = <controller_part> no_band_leader_grab
			if (<character_id> = none)
				cas_get_random_preset_character savegame = <savegame> part = <controller_part>
			endif
			SetPlayerInfo <index> character_id = <character_id>
		endif
	endif
	index = (<index> + 1)
	repeat 8
endscript

script poll_party_object 
	NetSessionFunc \{obj = party
		func = get_party_members}
	GetArraySize <connections>
	<connections_size> = <array_size>
	if (<connections_size> > 0)
		<index> = 0
		begin
		if ((<connections> [<index>]).is_local = 0)
			is_net_player_in_struct {
				user_id_first = ((<connections> [<index>]).user_id [0])
				user_id_second = ((<connections> [<index>]).user_id [1])
				controller_index = ((<connections> [<index>]).controller_index)
			}
			if (<player_in_struct> = 0)
				printf \{qs("\LADD PLAYER FROM PARTY POLL")}
				change \{respond_to_signin_changed_all_players = 1}
				NetSessionFunc \{obj = party
					func = get_shared_data}
				FormatText checksumname = player_data 'player_%d' d = ((<connections> [<index>]).party_id)
				if StructureContains Structure = <party_shared_data> <player_data>
					part = ((<party_shared_data>.<player_data>).player_part)
					earnings = ((<party_shared_data>.<player_data>).player_career_earnings)
				else
					switch ((<connections> [<index>]).instrument)
						case eGUITAR
						part = guitar
						case eMICROPHONE
						part = Vocals
						case eDRUMS
						part = drum
						default
						part = guitar
					endswitch
					earnings = 0
				endif
				if ui_slots_are_full
					printf \{qs("\LMust remove a ui slot")}
					remove_locals_not_ingame \{one_player}
				endif
				add_remove_player_to_net_ui {
					action = Add
					index = ((<connections> [<index>]).controller_index)
					player_type = remote
					name = ((<connections> [<index>]).gamertag)
					net_id_first = ((<connections> [<index>]).user_id [0])
					net_id_second = ((<connections> [<index>]).user_id [1])
					controller_type = controller
					part = <part>
					career_earnings = <earnings>
					local_client = 0
					obj_id = -1
				}
			else
				NetSessionFunc \{obj = party
					func = get_shared_data}
				FormatText checksumname = player_data 'player_%d' d = ((<connections> [<index>]).party_id)
				if StructureContains Structure = <party_shared_data> <player_data>
					GetPlayerInfo <info_index> part
					GetPlayerInfo <info_index> career_earnings
					if NOT (((<party_shared_data>.<player_data>).player_part = <part>))
						SetPlayerInfo <info_index> part = ((<party_shared_data>.<player_data>).player_part)
						SetPlayerInfo <info_index> career_earnings = ((<party_shared_data>.<player_data>).player_career_earnings)
						change \{need_to_refresh_player_slots = 1}
					elseif NOT (((<party_shared_data>.<player_data>).player_career_earnings = <career_earnings>))
						SetPlayerInfo <info_index> career_earnings = ((<party_shared_data>.<player_data>).player_career_earnings)
						change \{need_to_refresh_player_slots = 1}
					endif
				endif
			endif
		else
			is_net_player_in_struct {
				user_id_first = ((<connections> [<index>]).user_id [0])
				user_id_second = ((<connections> [<index>]).user_id [1])
				controller_index = ((<connections> [<index>]).controller_index)
			}
			if (<player_in_struct> = 1)
				GetPlayerInfo <info_index> controller
				if NetSessionFunc func = IsControllerInGame params = {controller = <controller>}
					NetSessionFunc \{obj = party
						func = get_shared_data}
					FormatText checksumname = player_data 'player_%d' d = ((<connections> [<index>]).party_id)
					SetPlayerInfo <info_index> party_id = ((<connections> [<index>]).party_id)
					if StructureContains Structure = <party_shared_data> <player_data>
						GetPlayerInfo <info_index> part
						get_controller_type controller_index = ((<connections> [<index>]).controller_index)
						if (<controller_type> = controller)
							<controller_type> = Vocals
						endif
						if (<controller_type> != <part>)
							if NOT (<controller_type> = guitar && <part> = Bass)
								<part> = <controller_type>
								SetPlayerInfo <info_index> part = <part>
								change \{need_to_refresh_player_slots = 1}
							endif
						endif
						if NOT (((<party_shared_data>.<player_data>).player_part = <part>))
							printf \{qs("\Lsomething is different update the party info")}
							get_savegame_from_controller controller = <controller>
							get_current_band_info
							GetGlobalTags <band_info> savegame = <savegame> param = career_earnings
							FormatText checksumname = player_info 'player_%d' d = ((<connections> [<index>]).party_id)
							FormatText checksumname = player_status 'player%d_status' d = <info_index>
							party_info = {}
							AppendStruct {
								struct = party_info
								field = <player_info>
								params = {
									player_part = ($<player_status>.part)
									player_career_earnings = <career_earnings>
								}
							}
							NetSessionFunc obj = party func = append_shared_data params = {data = <party_info>}
						endif
					else
						printf \{qs("\Lfirst time through update party info")}
						get_savegame_from_controller controller = <controller>
						get_current_band_info
						GetGlobalTags <band_info> savegame = <savegame> param = career_earnings
						FormatText checksumname = player_info 'player_%d' d = ((<connections> [<index>]).party_id)
						FormatText checksumname = player_status 'player%d_status' d = <info_index>
						party_info = {}
						AppendStruct {
							struct = party_info
							field = <player_info>
							params = {
								player_part = ($<player_status>.part)
								player_career_earnings = <career_earnings>
							}
						}
						NetSessionFunc obj = party func = append_shared_data params = {data = <party_info>}
					endif
				endif
			endif
		endif
		<index> = (<index> + 1)
		repeat <connections_size>
	endif
	OnlineLobbyInterface :GetTags
	if ScreenElementExists id = <player_slots_menu_id>
		<player_slots_menu_id> :GetTags
		GetArraySize \{all_players_checksum}
		i = 0
		begin
		if (<all_players_checksum> [<i>] = remote)
			if (<connections_size> > 0)
				<index> = 0
				<found> = 0
				begin
				if ((<connections> [<index>]).is_local = 0)
					GetPlayerInfo (<i> + 1) net_id_first
					GetPlayerInfo (<i> + 1) net_id_second
					if ((((<connections> [<index>]).user_id [0]) = <net_id_first>) &&
							(((<connections> [<index>]).user_id [1]) = <net_id_second>))
						if IsPs3
							FormatText checksumname = gamertag 'gamertag_%d' d = <i>
							if LocalizedStringEquals a = ((<connections> [<index>]).gamertag) b = ($<gamertag>)
								<found> = 1
								break
							endif
						else
							<found> = 1
							break
						endif
					endif
				endif
				<index> = (<index> + 1)
				repeat <connections_size>
				if (<found> = 0)
					change_handle_signin_if_no_remotes
					add_remove_player_to_net_ui {
						action = remove
						ui_slot = <i>
						player_type = remote
					}
				endif
			endif
		endif
		i = (<i> + 1)
		repeat <array_size>
	endif
	if NOT NetSessionFunc \{obj = party
			func = is_host}
		NetSessionFunc \{obj = party
			func = get_shared_data}
		if StructureContains Structure = <party_shared_data> game_mode
			NetOptions :Pref_Choose name = game_modes index = (<party_shared_data>.game_mode)
			NetOptions :Pref_Get \{name = game_modes}
			FormatText TextName = game_mode_text qs("MODE: %d") d = <display_string>
			if ScreenElementExists \{id = OnlineLobbyInterface}
				OnlineLobbyInterface :SE_SetProps {
					matchmaking_game_mode_text = <game_mode_text>
				}
			endif
		endif
	endif
endscript

script change_handle_signin_if_no_remotes 
	has_remote = 0
	NetSessionFunc \{obj = party
		func = get_party_members}
	GetArraySize <connections>
	if (<array_size> > 0)
		i = 0
		begin
		if ((<connections> [<i>]).is_local = 0)
			<has_remote> = 1
			break
		endif
		<i> = (<i> + 1)
		repeat <array_size>
	endif
	if (<has_remote> = 0)
		change \{respond_to_signin_changed_all_players = 0}
	endif
endscript

script check_for_local_controller_change \{controller_index = -1}
	if OnlineLobbyInterface :Desc_ResolveAlias \{name = alias_online_lobby_right_side}
		if <resolved_id> :Desc_ResolveAlias name = alias_player_slots_menu
			if (<controller_index> = -1)
				printf \{qs("\Ldidn't recieve a controller index")}
				return
			endif
			<resolved_id> :GetTags
			if (<state> = active)
				if (<local_controllers> [<controller_index>] = unplugged)
					return \{change = 1}
				else
					return \{change = 0}
				endif
			elseif (<state> = inactive)
				if NOT (<local_controllers> [<controller_index>] = unplugged)
					return \{change = 1}
				else
					return \{change = 0}
				endif
			endif
		endif
	endif
endscript

script check_for_signin_signin_change \{controller_index = -1}
	if OnlineLobbyInterface :Desc_ResolveAlias \{name = alias_online_lobby_right_side}
		if <resolved_id> :Desc_ResolveAlias name = alias_player_slots_menu
			if (<controller_index> = -1)
				printf \{qs("\Ldidn't recieve a controller index")}
				return
			endif
			<resolved_id> :GetTags
			get_controller_corresponding_ui_slot controller = <controller_index>
			if (<state> = signed_in)
				if (<all_players_checksum> [<ui_slot>] = local_not_signed_in)
					return \{change = 1}
				else
					return \{change = 0}
				endif
			elseif (<state> = signed_out)
				if (<all_players_checksum> [<ui_slot>] = local_signed_in)
					return \{change = 1}
				else
					return \{change = 0}
				endif
			endif
		endif
	endif
endscript

script check_for_controller_change \{controller_index = -1}
	if OnlineLobbyInterface :Desc_ResolveAlias \{name = alias_player_slots_vmenu}
		if (<controller_index> = -1)
			printf \{qs("\Ldidn't recieve a controller index")}
			return
		endif
		get_player_num_from_controller controller_index = <controller_index>
		get_controller_type controller_index = <controller_index>
		if (<player_num> > 0)
			GetPlayerInfo <player_num> part
			switch <controller_type>
				case guitar
				if NOT (<part> = Bass || <part> = guitar)
					NetOptions :Pref_GetStruct \{name = game_modes}
					search_mode = (<pref_struct>.search_chk)
					if (<search_mode> = p2_pro_faceoff_bass || <search_mode> = p2_faceoff_bass)
						SetPlayerInfo <player_num> part = Bass
					else
						SetPlayerInfo <player_num> part = guitar
					endif
					return \{change = 1}
				endif
				case drum
				if NOT (<part> = drum)
					SetPlayerInfo <player_num> part = drum
					return \{change = 1}
				endif
				case Vocals
				case controller
				if NOT (<part> = Vocals)
					SetPlayerInfo <player_num> part = Vocals
					return \{change = 1}
				endif
			endswitch
		endif
		return \{change = 0}
	endif
endscript

script add_remove_player_to_net_ui 
	if NOT ScreenElementExists \{id = OnlineLobbyInterface}
		return
	endif
	OnlineLobbyInterface :GetTags
	if ScreenElementExists id = <player_slots_menu_id>
		<player_slots_menu_id> :GetTags
		if (<action> = Add)
			printf qs("\LAdding player type - %d") d = <player_type>
			if (<player_type> = local_signed_in || <player_type> = remote)
				players_to_add = 1
			else
				players_to_add = 0
			endif
			get_next_available_slot slot_type = <player_type>
			if (<available_slot> = -1)
				printf \{qs("\LWe are out of SLOTS can't add this player")}
				return
			endif
			<player_slots_menu_id> :GetTags
			if (<player_type> = local_not_signed_in || <player_type> = local_signed_in)
				FormatText checksumname = controller_status 'plugged_in_%d' d = <available_slot>
				if (-1 != <index>)
					SetArrayElement ArrayName = local_controllers index = <index> newvalue = <controller_status>
				else
					printf \{qs("\LWe have a index of -1!")}
					printstruct <...>
					printscriptinfo \{'add_remove_player_to_net_ui'}
					return
				endif
			endif
			SetArrayElement ArrayName = all_players_checksum index = <available_slot> newvalue = <player_type>
			<player_slots_menu_id> :SetTags {
				all_players_checksum = <all_players_checksum>
				local_controllers = <local_controllers>
				num_players_in_session = (<num_players_in_session> + <players_to_add>)
			}
			if (<player_type> = local_signed_in || <player_type> = remote)
				add_player_to_player_status_structs <...>
			endif
		elseif (<action> = remove)
			printf qs("\LRemoving player type - %d") d = <player_type>
			if (<player_type> = local_signed_in || <player_type> = remote)
				players_to_remove = 1
			else
				players_to_remove = 0
			endif
			if (<player_type> = local_not_signed_in || <player_type> = local_signed_in)
				if (-1 != <index>)
					get_controller_corresponding_ui_slot controller = <index>
					SetArrayElement ArrayName = local_controllers index = <index> newvalue = unplugged
					SetArrayElement ArrayName = all_players_checksum index = <ui_slot> newvalue = empty
				else
					printf \{qs("\L!!!! index = -1!!!!")}
					printstruct <...>
					return
				endif
			else
				SetArrayElement ArrayName = all_players_checksum index = <ui_slot> newvalue = empty
			endif
			<player_slots_menu_id> :SetTags {
				all_players_checksum = <all_players_checksum>
				local_controllers = <local_controllers>
				num_players_in_session = (<num_players_in_session> - <players_to_remove>)
			}
			if NOT (<player_type> = remote)
				is_controller_online controller_index = <index>
				if (<online> = 1)
					NetSessionFunc func = RemoveController params = {controller = <index>}
				endif
			endif
			remove_player_from_player_status_structs index = <ui_slot>
		elseif (<action> = replace)
			printf qs("\LReplace player type - %d") d = <player_type>
			get_controller_corresponding_ui_slot controller = <index>
			SetArrayElement ArrayName = local_controllers index = <index> newvalue = unplugged
			SetArrayElement ArrayName = all_players_checksum index = <ui_slot> newvalue = empty
			<player_slots_menu_id> :SetTags {
				all_players_checksum = <all_players_checksum>
				local_controllers = <local_controllers>
			}
			add_remove_player_to_net_ui action = Add index = <index> player_type = <player_type>
			return
		endif
		change \{need_to_refresh_player_slots = 1}
	endif
endscript

script add_player_to_player_status_structs 
	FormatText checksumname = player_status 'player%d_status' d = (<available_slot> + 1)
	if (<player_type> = local_signed_in)
		NetSessionFunc obj = match func = get_gamertag params = {controller = <index>}
		GetNetID controller_index = <index>
		get_controller_type controller_index = <index>
		change structurename = <player_status> controller = <index>
		local_client = 1
		obj_id = -1
		get_savegame_from_controller controller = <index>
		get_current_band_info
		GetGlobalTags <band_info> savegame = <savegame> param = career_earnings
		if NOT GotParam \{part}
			part = <controller_type>
			if (<part> = guitar && ($<player_status>.part = Bass))
				<part> = Bass
			endif
			if (<part> = controller)
				<part> = Vocals
			endif
		endif
	elseif (<player_type> = remote)
		change structurename = <player_status> controller = <index>
		local_client = 0
	endif
	FormatText checksumname = gamertag 'gamertag_%d' d = <available_slot>
	change globalname = <gamertag> newvalue = <name>
	change structurename = <player_status> gamertag = <gamertag>
	change structurename = <player_status> net_id_first = <net_id_first>
	change structurename = <player_status> net_id_second = <net_id_second>
	change structurename = <player_status> controller_type = <controller_type>
	change structurename = <player_status> is_local_client = <local_client>
	change structurename = <player_status> net_obj_id = <obj_id>
	if GotParam \{part}
		change structurename = <player_status> part = <part>
	endif
	if GotParam \{career_earnings}
		change structurename = <player_status> career_earnings = <career_earnings>
	endif
endscript

script remove_player_from_player_status_structs 
	FormatText checksumname = player_status 'player%d_status' d = (<index> + 1)
	change structurename = <player_status> net_id_first = 0
	change structurename = <player_status> net_id_second = 0
	change structurename = <player_status> is_local_client = 0
	change structurename = <player_status> net_obj_id = -1
	change structurename = <player_status> career_earnings = 0
	change structurename = <player_status> lefty_flip = 0
endscript

script get_next_available_slot 
	OnlineLobbyInterface :GetTags
	<player_slots_menu_id> :GetTags
	slot = -1
	if (<slot_type> = local_not_signed_in)
		GetArraySize \{all_players_checksum}
		i = 0
		begin
		if (<all_players_checksum> [<i>] = empty)
			<slot> = <i>
			break
		endif
		i = (<i> + 1)
		repeat <array_size>
	elseif (<slot_type> = remote)
		GetArraySize \{all_players_checksum}
		i = 0
		begin
		if (<all_players_checksum> [<i>] = empty)
			<slot> = <i>
			break
		elseif (<all_players_checksum> [<i>] = local_not_signed_in)
			shift_player_slots starting_point = <i>
			<slot> = <i>
			break
		endif
		i = (<i> + 1)
		repeat <array_size>
	elseif (<slot_type> = local_signed_in)
		GetArraySize \{all_players_checksum}
		i = 0
		begin
		if (<all_players_checksum> [<i>] = empty)
			<slot> = <i>
			break
		elseif (<all_players_checksum> [<i>] = remote)
			shift_player_slots starting_point = <i>
			<slot> = <i>
			break
		elseif (<all_players_checksum> [<i>] = local_not_signed_in)
			shift_player_slots starting_point = <i>
			<slot> = <i>
			break
		endif
		i = (<i> + 1)
		repeat <array_size>
	endif
	return available_slot = <slot>
endscript

script shift_player_slots 
	OnlineLobbyInterface :GetTags
	<player_slots_menu_id> :GetTags
	GetArraySize \{all_players_checksum}
	i = <starting_point>
	shift_value_current = (<all_players_checksum> [<i>])
	shift_value_next = (<all_players_checksum> [(<i> + 1)])
	GetPlayerInfo (<i> + 1) net_id_first
	GetPlayerInfo (<i> + 1) net_id_second
	GetPlayerInfo (<i> + 1) controller
	GetPlayerInfo (<i> + 1) is_local_client
	GetPlayerInfo (<i> + 1) part
	GetPlayerInfo (<i> + 1) career_earnings
	GetPlayerInfo (<i> + 1) difficulty
	GetPlayerInfo (<i> + 1) lefty_flip
	GetPlayerInfo (<i> + 1) character_id
	GetPlayerInfo (<i> + 1) vocals_highway_view
	FormatText checksumname = gamertag 'gamertag_%d' d = (<i>)
	current_net_info = {
		net_id_first = <net_id_first>
		net_id_second = <net_id_second>
		gamertag = ($<gamertag>)
		controller = <controller>
		is_local = <is_local_client>
		part = <part>
		earnings = <career_earnings>
		difficulty = <difficulty>
		lefty_flip = <lefty_flip>
		character_id = <character_id>
		vocals_highway_view = <vocals_highway_view>
	}
	FormatText checksumname = gamertag 'gamertag_%d' d = (<i> + 1)
	GetPlayerInfo (<i> + 2) net_id_first
	GetPlayerInfo (<i> + 2) net_id_second
	GetPlayerInfo (<i> + 2) controller
	GetPlayerInfo (<i> + 2) is_local_client
	GetPlayerInfo (<i> + 2) part
	GetPlayerInfo (<i> + 2) career_earnings
	GetPlayerInfo (<i> + 2) difficulty
	GetPlayerInfo (<i> + 2) lefty_flip
	GetPlayerInfo (<i> + 2) character_id
	GetPlayerInfo (<i> + 2) vocals_highway_view
	next_net_info = {
		net_id_first = <net_id_first>
		net_id_second = <net_id_second>
		gamertag = ($<gamertag>)
		controller = <controller>
		is_local = <is_local_client>
		part = <part>
		earnings = <career_earnings>
		difficulty = <difficulty>
		lefty_flip = <lefty_flip>
		character_id = <character_id>
		vocals_highway_view = <vocals_highway_view>
	}
	get_ui_slot_corresponding_controller target_ui_slot = <i>
	if (<controller> = -1)
		controller_value = unplugged
	else
		controller_value = (<local_controllers> [<controller>])
	endif
	SetArrayElement ArrayName = all_players_checksum index = <i> newvalue = empty
	begin
	if NOT (<controller_value> = unplugged)
		FormatText checksumname = controller_status 'plugged_in_%d' d = (<i> + 1)
		SetArrayElement ArrayName = local_controllers index = <controller> newvalue = <controller_status>
	endif
	SetArrayElement ArrayName = all_players_checksum index = (<i> + 1) newvalue = <shift_value_current>
	copy_net_info_into_struct destination_index = (<i> + 2) info = <current_net_info>
	if ((<i> + 2) = <array_size>)
		break
	endif
	current_net_info = {
		net_id_first = (<next_net_info>.net_id_first)
		net_id_second = (<next_net_info>.net_id_second)
		gamertag = (<next_net_info>.gamertag)
		controller = (<next_net_info>.controller)
		is_local = (<next_net_info>.is_local)
		part = (<next_net_info>.part)
		earnings = (<next_net_info>.earnings)
		difficulty = (<next_net_info>.difficulty)
		lefty_flip = (<next_net_info>.lefty_flip)
		character_id = (<next_net_info>.character_id)
		vocals_highway_view = (<next_net_info>.vocals_highway_view)
	}
	GetPlayerInfo (<i> + 3) net_id_first
	GetPlayerInfo (<i> + 3) net_id_second
	GetPlayerInfo (<i> + 3) controller
	GetPlayerInfo (<i> + 3) is_local_client
	GetPlayerInfo (<i> + 3) part
	GetPlayerInfo (<i> + 3) career_earnings
	GetPlayerInfo (<i> + 3) difficulty
	GetPlayerInfo (<i> + 3) lefty_flip
	GetPlayerInfo (<i> + 3) character_id
	GetPlayerInfo (<i> + 3) vocals_highway_view
	FormatText checksumname = gamertag 'gamertag_%d' d = (<i> + 2)
	next_net_info = {
		net_id_first = <net_id_first>
		net_id_second = <net_id_second>
		gamertag = ($<gamertag>)
		controller = <controller>
		is_local = <is_local_client>
		part = <part>
		earnings = <career_earnings>
		difficulty = <difficulty>
		lefty_flip = <lefty_flip>
		character_id = <character_id>
		vocals_highway_view = <vocals_highway_view>
	}
	shift_value_current = <shift_value_next>
	shift_value_next = (<all_players_checksum> [(<i> + 2)])
	get_ui_slot_corresponding_controller target_ui_slot = (<i> + 1)
	if (<controller> = -1)
		controller_value = unplugged
	else
		controller_value = (<local_controllers> [<controller>])
	endif
	i = (<i> + 1)
	repeat <array_size>
	<player_slots_menu_id> :SetTags all_players_checksum = <all_players_checksum> local_controllers = <local_controllers>
endscript

script copy_net_info_into_struct 
	SetPlayerInfo <destination_index> net_id_first = (<info>.net_id_first)
	SetPlayerInfo <destination_index> net_id_second = (<info>.net_id_second)
	SetPlayerInfo <destination_index> controller = (<info>.controller)
	SetPlayerInfo <destination_index> is_local_client = (<info>.is_local)
	SetPlayerInfo <destination_index> part = (<info>.part)
	SetPlayerInfo <destination_index> career_earnings = (<info>.earnings)
	SetPlayerInfo <destination_index> difficulty = (<info>.difficulty)
	SetPlayerInfo <destination_index> lefty_flip = (<info>.lefty_flip)
	SetPlayerInfo <destination_index> lefthanded_gems = (<info>.lefty_flip)
	SetPlayerInfo <destination_index> lefthanded_button_ups = (<info>.lefty_flip)
	SetPlayerInfo <destination_index> lefthanded_button_ups_flip_save = (<info>.lefty_flip)
	SetPlayerInfo <destination_index> lefthanded_gems_flip_save = (<info>.lefty_flip)
	SetPlayerInfo <destination_index> character_id = (<info>.character_id)
	SetPlayerInfo <destination_index> vocals_highway_view = (<info>.vocals_highway_view)
	FormatText checksumname = gamertag 'gamertag_%d' d = (<destination_index> -1)
	change globalname = <gamertag> newvalue = (<info>.gamertag)
	MonitorControllerStates
endscript

script get_controller_corresponding_ui_slot 
	OnlineLobbyInterface :GetTags
	<player_slots_menu_id> :GetTags
	switch (<local_controllers> [<controller>])
		case plugged_in_0
		return \{ui_slot = 0}
		case plugged_in_1
		return \{ui_slot = 1}
		case plugged_in_2
		return \{ui_slot = 2}
		case plugged_in_3
		return \{ui_slot = 3}
		case plugged_in_4
		return \{ui_slot = 4}
		case plugged_in_5
		return \{ui_slot = 5}
		case plugged_in_6
		return \{ui_slot = 6}
		case plugged_in_7
		return \{ui_slot = 7}
		default
		return \{ui_slot = -1}
	endswitch
endscript

script get_ui_slot_corresponding_controller 
	OnlineLobbyInterface :GetTags
	<player_slots_menu_id> :GetTags
	GetArraySize \{local_controllers}
	controller = 0
	begin
	get_controller_corresponding_ui_slot controller = <controller>
	printf qs(0xd99ce6fd) d = <controller> e = <ui_slot> f = <target_ui_slot>
	if (<ui_slot> = <target_ui_slot>)
		return controller = <controller>
	endif
	controller = (<controller> + 1)
	repeat <array_size>
	return \{controller = -1}
endscript

script leave_net_main_menu 
	RequireParams \{[
			device_num
		]
		all}
	create_loading_screen
	generic_event_back \{state = UIstate_mainmenu}
	change \{is_network_game = 0}
endscript

script refresh_online_lobby 
	Wait \{10
		gameframes}
	printf \{qs("\LCalling menu_refresh")}
	ui_event_wait \{event = menu_refresh}
endscript

script matchmaking_host_disband_party 
	printf \{qs("\Lmatchmaking_host_disband_party")}
	SetSpawnInstanceLimits \{max = 1
		management = ignore_spawn_request}
	if Is_ui_event_running
		return
	endif
	NetSessionFunc \{obj = party
		func = disband_party_session}
	net_clear_all_remote_player_status
	if ScreenElementExists \{id = OnlineLobbyInterface}
		OnlineLobbyInterface :Obj_SpawnScriptLater \{refresh_online_lobby}
	endif
	generic_event_back
endscript

script matchmaking_SD_eject_spawned 
	begin
	if cancel_start_matchmaking
		WaitOneGameFrame
		FormatText TextName = errorText qs(0x22ed234f) s = (qs(0x87c9b5d7))
		create_new_generic_popup {
			popup_type = error_menu
			text = <errorText>
			error_func = destroy_generic_popup
		}
		return
	endif
	WaitOneGameFrame
	repeat
endscript

script poll_matchmaking_for_SD_eject 
	begin
	if CNTSDPeekCardWasEjected
		spawnscriptnow \{matchmaking_SD_eject_spawned}
		return
	endif
	WaitOneGameFrame
	repeat
endscript
g_globe_pos = (100.0, 50.0)
g_globe_dims = (50.0, 50.0)

script get_net_loading_globe_pos 
	<scale> = (1.0, 1.0)
	<offset> = (0.0, 0.0)
	GetDisplaySettings
	if (<widescreen> = true)
		<scale> = (0.81, 1.0)
		<offset> = (64.0, 0.0)
	endif
	<globe_pos> = (($g_globe_pos * <scale>) + <offset>)
	<globe_dims> = ($g_globe_dims * <scale>)
	return globe_pos = <globe_pos> globe_dims = <globe_dims>
endscript

script create_start_matchmaking_container \{friends = none
		action = HOST}
	destroy_popup_warning_menu
	if NOT (<friends> = none)
		if (<friends> = HOST)
			if GotParam \{friend_name}
				FormatText TextName = text qs(0x20e6bde1) s = <friend_name>
			else
				text = qs(0xe2b76602)
			endif
		else
			if GotParam \{friend_name}
				FormatText TextName = text qs(0x00d56316) s = <friend_name>
			else
				text = qs(0x8dd4c859)
			endif
		endif
		create_popup_warning_menu {
			title = qs(0x982360c4)
			textblock = {
				text = <text>
			}
			parent = OnlineLobbyInterface
			no_background
			use_all_controllers
			options = [
				{
					func = cancel_start_matchmaking
					func_params = {friends}
					text = qs("CANCEL")
				}
			]
		}
	else
		create_popup_warning_menu \{title = qs("SEARCHING")
			textblock = {
				text = qs("Searching for players...")
			}
			parent = OnlineLobbyInterface
			no_background
			use_all_controllers
			options = [
				{
					func = cancel_start_matchmaking
					text = qs("CANCEL")
				}
			]}
		clean_up_user_control_helpers
		add_user_control_helper \{text = qs("SELECT")
			button = green
			z = 100000}
	endif
	CreateScreenElement \{type = SpriteElement
		parent = PopupElement
		texture = online_load_wheel
		pos = (654.0, 400.0)
		dims = (128.0, 128.0)
		just = [
			center
			center
		]
		z_priority = 521}
	PopupElement :Obj_SpawnScriptNow animate_online_icon params = {id = <id>}
	PopupElement :Obj_SpawnScriptNow update_players_found params = {<...>}
	if (($SD_SongStruct_Valid) = 1)
		RunScriptOnScreenElement \{id = PopupElement
			poll_matchmaking_for_SD_eject}
	endif
	PopupElement :Obj_SpawnScriptNow \{after_condition
		params = {
			condition = {
				call_not
				struct = {
					is_valid_instrument_config
					no_spam
				}
			}
			call = {
				cancel_start_matchmaking
				invalid_config
			}
		}}
endscript
last_cancel_matchmaking_time = 0

script cancel_start_matchmaking 
	begin
	if NOT IsDwcInPotentiallyBlockingCall
		if NOT GotParam \{from_invalid}
			if ScriptIsRunning \{check_invite_valid}
				KillSpawnedScript \{name = check_invite_valid}
			endif
		endif
		if GotParam \{friends}
			GetTrueStartTime
			change last_cancel_matchmaking_time = <StartTime>
		endif
		NetSessionFunc \{obj = match
			func = cancel_join_server}
		NetSessionFunc \{obj = session
			func = get_matchmaking_status}
		if (<state> = eSEARCHING)
			cancel_join_server
			printf \{qs(0xcd8bb11c)}
		else
			quit_network_game
			printf \{qs(0xbff4520f)}
		endif
		change \{net_new_matchmaking_ui_flag = 0}
		OnlineLobbyInterface :GetTags
		if NOT GotParam \{gotofriends}
			<player_slots_menu_id> :Obj_SpawnScriptLater update_player_slots_ui
		endif
		<player_slots_menu_id> :Obj_KillSpawnedScript name = poll_for_controller_change_and_disconnect
		destroy_searching_ui
		if GotParam \{gotofriends}
			change \{net_starting_matchmaking = 0}
			net_wii_friends
			return \{true}
		endif
		Wait \{1
			seconds}
		online_lobby_setup_helper_controls
		change \{net_starting_matchmaking = 0}
		refresh_player_slots_ui
		LaunchEvent \{type = focus
			target = current_menu}
		if GotParam \{invalid_config}
			create_intrument_config_warning
		endif
		return \{true}
	else
		stars
		printf \{qs(0x996de991)}
		stars
		spawnscriptnow \{open_net_problems_icon}
		if NOT GotParam \{invalid_config}
			return \{false}
		endif
	endif
	repeat
endscript

script destroy_searching_ui 
	destroy_popup_warning_menu
	set_focus_color
	set_unfocus_color
endscript

script update_players_found 
	<time_waited> = 0
	begin
	if NOT IsDwcInPotentiallyBlockingCall
		if (<time_waited> >= 120)
			create_confirm_search_again <...>
			break
		endif
	endif
	Wait \{1.0
		seconds}
	<time_waited> = (<time_waited> + 1.0)
	repeat
endscript

script create_confirm_search_again \{friends = none}
	destroy_searching_ui
	if (<friends> = none)
		create_popup_warning_menu \{title = qs("UPDATE")
			textblock = {
				text = qs("There are currently no games available that match your search criteria.")
			}
			parent = current_menu
			no_background
			options = [
				{
					func = continue_matchmaking_search
					text = qs("CONTINUE")
				}
				{
					func = cancel_start_matchmaking
					text = qs("CANCEL SEARCH")
				}
			]}
	else
		create_popup_warning_menu {
			title = qs("UPDATE")
			textblock = {
				text = qs(0x5f8ebe3e)
			}
			parent = current_menu
			no_background
			options = [
				{
					func = continue_matchmaking_search
					func_params = {<...>}
					text = qs("CONTINUE")
				}
				{
					func = cancel_start_matchmaking
					func_params = {friends}
					text = qs("CANCEL")
				}
			]
		}
	endif
	if (($SD_SongStruct_Valid) = 1)
		RunScriptOnScreenElement \{id = PopupElement
			poll_matchmaking_for_SD_eject}
	endif
endscript

script continue_matchmaking_search 
	destroy_popup_warning_menu
	create_start_matchmaking_container <...>
endscript

script create_signin_container 
	CreateScreenElement \{type = ContainerElement
		parent = OnlineLobbyInterface
		id = online_lobby_signin_container
		event_handlers = [
			{
				pad_choose
				signin_or_join_game
			}
		]}
	update_signed_in_controllers
	LaunchEvent \{type = focus
		target = online_lobby_signin_container}
endscript

script update_signed_in_controllers 
	printf \{qs("\L---update_signed_in_controllers")}
	if ScreenElementExists \{id = OnlineLobbyInterface}
		if ScreenElementExists \{id = online_lobby_signin_container}
			non_signed_in_controllers = []
			signed_in_controllers = []
			GetActiveControllers
			GetArraySize <active_controllers>
			i = 0
			begin
			if (<active_controllers> [<i>] = 1)
				if NOT CheckForSignIn controller_index = <i> dont_set_primary
					AddArrayElement array = <non_signed_in_controllers> element = <i>
					<non_signed_in_controllers> = <array>
				elseif NOT NetSessionFunc func = IsControllerInGame params = {controller = <i>}
					AddArrayElement array = <non_signed_in_controllers> element = <i>
					<non_signed_in_controllers> = <array>
				else
					AddArrayElement array = <signed_in_controllers> element = <i>
					<signed_in_controllers> = <array>
				endif
			else
				AddArrayElement array = <non_signed_in_controllers> element = <i>
				<non_signed_in_controllers> = <array>
			endif
			<i> = (<i> + 1)
			repeat <array_size>
			AddArrayElement array = <non_signed_in_controllers> element = <i>
			<non_signed_in_controllers> = <array>
			online_lobby_signin_container :SE_SetProps {exclusive_device = <non_signed_in_controllers>}
			GetArraySize <non_signed_in_controllers>
		endif
		if OnlineLobbyInterface :Desc_ResolveAlias \{name = alias_matchmaking_vmenu}
			<resolved_id> :SE_SetProps {exclusive_device = <signed_in_controllers>}
		endif
		if OnlineLobbyInterface :Desc_ResolveAlias \{name = alias_online_lobby_right_side}
			if <resolved_id> :Desc_ResolveAlias name = alias_player_slots_menu
				<resolved_id> :SE_SetProps {exclusive_device = <signed_in_controllers>}
			endif
		endif
	endif
endscript

script signin_or_join_game 
	printf \{qs("\Lsignin_or_join_game")}
	RequireParams \{[
			device_num
		]
		all}
	if NetSessionFunc \{obj = party
			func = is_host}
		if ($net_starting_matchmaking = 0)
			change \{net_block_matchmaking = 1}
			if NOT (party_is_full)
				if isXenon
					if NOT CheckForSignIn controller_index = <device_num> dont_set_primary
						generic_menu_pad_choose_sound
						if OnlineLobbyInterface :Desc_ResolveAlias \{name = alias_online_lobby_right_side}
							if <resolved_id> :Desc_ResolveAlias name = alias_player_slots_menu
								<resolved_id> :Obj_KillSpawnedScript name = update_player_slots_ui
							endif
						endif
						if CheckForSignIn local controller controller_index = <device_num>
							NetSessionFunc \{func = showsigninui
								params = {
									convert_offline_to_guest
								}}
						else
							NetSessionFunc \{func = ShowSignInUI4Pane
								params = {
									online_only
								}}
						endif
						wait_for_blade_complete
						Wait \{1.0
							seconds}
						if OnlineLobbyInterface :Desc_ResolveAlias \{name = alias_online_lobby_right_side}
							if <resolved_id> :Desc_ResolveAlias name = alias_player_slots_menu
								<resolved_id> :Obj_SpawnScriptNow update_player_slots_ui
							endif
						endif
					else
						generic_menu_pad_choose_sound
						if can_add_vocals_player device_num = <device_num>
							NetSessionFunc func = AddControllers params = {controller = <device_num>}
							if NOT NetSessionFunc func = XenonIsGuest params = {controller_index = <device_num>}
								net_clear_all_remote_player_status
								generic_event_replace no_sound state = uistate_signin data = {device_num = <device_num> allow_back = 0 new_state = uistate_online primary = 0}
							else
								if IsScreenElementInFocus \{id = current_menu}
									online_lobby_setup_helper_controls
								else
									online_lobby_setup_helper_controls \{menu_type = right_hand}
								endif
								change \{need_to_refresh_player_slots = 1}
							endif
						else
							create_vocals_warning
						endif
					endif
				else
					if can_add_vocals_player device_num = <device_num>
						NetSessionFunc func = AddControllers params = {controller = <device_num>}
						restore_save_net_preferences controller_index = <device_num>
						if IsScreenElementInFocus \{id = current_menu}
							online_lobby_setup_helper_controls
						else
							online_lobby_setup_helper_controls \{menu_type = right_hand}
						endif
						change \{need_to_refresh_player_slots = 1}
					else
						create_vocals_warning
					endif
				endif
			endif
		endif
	endif
endscript

script set_gamemode_by_instrument 
	RequireParams \{[
			device_num
		]
		all}
	printf \{qs("\L---set_gamemode_by_instrument")}
	player_num = 1
	index = 1
	begin
	GetPlayerInfo <index> controller
	if (<device_num> = <controller>)
		<player_num> = <index>
		break
	endif
	index = (<index> + 1)
	repeat 4
	GetPlayerInfo <player_num> part
	search_checksum = p2_pro_faceoff
	NetOptions :Pref_Get \{name = game_modes}
	if (<checksum> = p2_pro_faceoff)
		switch (<part>)
			case guitar
			search_checksum = p2_pro_faceoff
			case Bass
			search_checksum = p2_pro_faceoff_bass
			case drum
			search_checksum = p2_pro_faceoff_drums
		endswitch
	elseif (<checksum> = p2_faceoff)
		switch (<part>)
			case guitar
			search_checksum = p2_faceoff
			case Bass
			search_checksum = p2_faceoff_bass
			case drum
			search_checksum = mode_extra_1
		endswitch
	endif
	set_game_mode_by_search_mode search_checksum = <search_checksum>
	NetOptions :Pref_GetStruct \{name = game_modes}
	printf qs("\LPlayer %d is playing %s and so game mode will be set to %g") d = <player_num> s = <part> g = (<pref_struct>.search_chk)
endscript

script set_game_mode_by_search_mode 
	RequireParams \{[
			search_checksum
		]
		all}
	NetOptions :Pref_Size \{name = game_modes}
	found = 0
	i = 0
	begin
	NetOptions :Pref_GetStruct name = game_modes index = <i>
	if (<pref_struct>.search_chk = <search_checksum>)
		printf qs(0x4ad03a75) i = <i>
		NetOptions :Pref_Choose name = game_modes index = <i>
		<found> = 1
		break
	endif
	<i> = (<i> + 1)
	repeat <size>
	if (<found> = 1)
		if NetSessionFunc \{obj = party
				func = is_host}
			NetOptions :Pref_Get \{name = game_modes}
			NetSessionFunc obj = party func = append_shared_data params = {data = {game_mode = <index>}}
		endif
	else
		ScriptAssert qs("\LCould not find game mode for search checksum %d") d = <search_checksum>
	endif
endscript

script start_matchmaking 
	printf \{qs("\L--- start_matchmaking")}
	RequireParams \{[
			device_num
		]
		all}
	if CheckForSignIn controller_index = <device_num>
		if vocalist_has_mic
			NetOptions :Pref_Get \{name = game_modes}
			if ((<checksum> = p2_pro_faceoff) || (<checksum> = p2_faceoff))
				set_gamemode_by_instrument device_num = <device_num>
			endif
			if is_valid_instrument_config
				set_characters_by_controller
				if NOT handle_online_SD_enumeration \{kick_back}
					return
				endif
				change \{disconnected_from_host_client = 0}
				change \{num_matchmaking_tries = 0}
				destroy_online_warning_message
				if IsPs3
					destroy_ps3_chat_warning_message
				endif
				NetOptions :Pref_Get \{name = game_modes}
				if (<checksum> = p2_battle)
					get_player_num_from_controller controller_index = ($primary_controller)
					if (<player_num> != -1)
						GetPlayerInfo <player_num> difficulty
						if (<difficulty> = easy_rhythm)
							checksum = easy
							SetPlayerInfo <player_num> difficulty = <checksum>
						endif
					endif
				endif
				<rand> = Random (@ 0 @ 1 )
				if (<rand> = 0)
					action = join
				else
					action = HOST
				endif
				ui_menu_select_sfx
				set_net_ui_to_searching action = <action>
				clear_temp_net_id_array
				setup_temp_net_id_array
				change \{net_new_matchmaking_ui_flag = 1}
				change \{net_num_player_settings_ack = 0}
				if (<action> = HOST)
					printf \{qs(0xb24bfaa0)}
					set_user_values_for_match
					set_network_preferences
					setup_and_post_game device_num = <device_num>
					OnlineLobbyInterface :GetTags
					<player_slots_menu_id> :Obj_SpawnScriptNow poll_for_controller_change_and_disconnect
				else
					printf \{qs(0x96fee678)}
					get_custom_match_search_params
					set_network_preferences
					DWCJoinGame <...> join_friends = 0
					OnlineLobbyInterface :GetTags
					<player_slots_menu_id> :Obj_SpawnScriptNow poll_for_controller_change_and_disconnect
				endif
			else
				menu_scroll_end_sound
				create_intrument_config_warning
			endif
		else
			menu_scroll_end_sound
			create_microphone_warning
		endif
	else
		menu_scroll_end_sound
	endif
endscript

script setup_temp_net_id_array 
	GetActiveControllers
	GetArraySize <active_controllers>
	i = 0
	begin
	if NetSessionFunc func = IsControllerInGame params = {controller = <i>}
		GetNetID controller_index = (<i>)
		NetSessionFunc obj = match func = get_gamertag params = {controller = <i>}
		SetArrayElement ArrayName = temp_net_id GlobalArray index = <i> newvalue = {net_id_first = <net_id_first> net_id_second = <net_id_second> name = <name>}
	endif
	<i> = (<i> + 1)
	repeat <array_size>
endscript

script vocalist_has_mic 
	found_vocalist = 0
	GetActiveControllers
	GetArraySize <active_controllers>
	i = 0
	begin
	if (<active_controllers> [<i>] = 1)
		if NetSessionFunc func = IsControllerInGame params = {controller = <i>}
			get_controller_type controller_index = <i>
			if (<controller_type> = Vocals || <controller_type> = controller)
				<found_vocalist> = 1
				if IsMicrophonePluggedIn \{number = 0}
					vocals_distribute_mics
					return \{true}
				elseif IsMicrophonePluggedIn \{number = 1}
					vocals_distribute_mics
					return \{true}
				elseif controller_has_headset controller = <i>
					vocals_distribute_mics
					return \{true}
				endif
			endif
		endif
	endif
	<i> = (<i> + 1)
	repeat <array_size>
	if (<found_vocalist> = 1)
		return \{false}
	else
		return \{true}
	endif
endscript

script create_microphone_warning 
	change \{net_no_focus_warning = 1}
	LaunchEvent \{type = unfocus
		target = current_menu}
	if IsPs3
		popup_text = qs("You must plug in a microphone with your controller to continue.")
	elseif isXenon
		popup_text = qs("You must connect a microphone or Xbox 360 Headset to continue.")
	else
		popup_text = qs(0x403a6f27)
	endif
	create_net_popup title = qs("WARNING") popup_text = <popup_text>
	if ScreenElementExists \{id = PopupElement}
		PopupElement :Obj_SpawnScriptNow \{wait_and_kill_config_warning_popup
			params = {
				helper_controls_script = online_lobby_setup_helper_controls
			}}
	endif
endscript

script is_valid_instrument_config 
	if NOT GotParam \{no_spam}
		printf \{qs("\L---is_valid_instrument_config")}
	endif
	num_bass = 0
	num_guitars = 0
	num_drums = 0
	num_mics = 0
	num_local_bass = 0
	num_local_guitars = 0
	num_local_drums = 0
	num_local_mics = 0
	num_local_players = 0
	num_players = 0
	override_bass_for_invite = 0
	if GotParam \{game_mode}
		search_mode = <game_mode>
		<override_bass_for_invite> = 1
	else
		NetOptions :Pref_GetStruct \{name = game_modes}
		search_mode = (<pref_struct>.search_chk)
	endif
	index = 0
	guitar_part_player = -1
	begin
	if NetSessionFunc func = IsControllerInGame params = {controller = <index>}
		<num_local_players> = (<num_local_players> + 1)
		<num_players> = (<num_players> + 1)
		get_player_num_from_controller controller_index = <index>
		get_controller_type controller_index = <index>
		GetPlayerInfo <player_num> part
		if NOT GotParam \{no_spam}
			printf qs(0x3216a9a6) d = <controller_type> s = <part>
		endif
		switch <controller_type>
			case guitar
			if NOT (<part> = Bass || <part> = guitar)
				return \{false}
			endif
			case drum
			if NOT (<part> = drum)
				return \{false}
			endif
			case Vocals
			case controller
			if NOT (<part> = Vocals)
				return \{false}
			endif
		endswitch
		switch (<part>)
			case Bass
			<num_bass> = (<num_bass> + 1)
			<num_local_bass> = (<num_local_bass> + 1)
			<num_guitars> = (<num_guitars> + 1)
			<num_local_guitars> = (<num_local_guitars> + 1)
			case guitar
			<num_guitars> = (<num_guitars> + 1)
			<num_local_guitars> = (<num_local_guitars> + 1)
			<guitar_part_player> = <player_num>
			case drum
			<num_drums> = (<num_drums> + 1)
			<num_local_drums> = (<num_local_drums> + 1)
			case Vocals
			<num_mics> = (<num_mics> + 1)
			<num_local_mics> = (<num_local_mics> + 1)
		endswitch
		if NOT GotParam \{no_spam}
			printf qs(0x7751799a) d = <player_num> e = <part>
		endif
	endif
	<index> = (<index> + 1)
	repeat 4
	if NOT GotParam \{no_spam}
		printstruct <...>
	endif
	if ((<num_guitars> > 4) || (<num_drums> > 2) || (<num_mics> > 2) ||
			(<num_local_guitars> > 2) || (<num_local_drums> > 1) || (<num_local_mics> > 1))
		return \{false}
	endif
	switch (<search_mode>)
		case p2_battle
		if (<num_local_players> = 1)
			if (<num_players> <= 2 && <num_drums> = 0 && <num_mics> = 0 && <num_bass> = 0)
				return \{true}
			endif
		endif
		case p2_faceoff
		case p2_pro_faceoff
		if (<num_local_players> = 1 && <num_players> <= 2)
			if (<num_guitars> != 0 && <num_mics> = 0 && <num_drums> = 0 && <num_bass> = 0)
				return \{true}
			endif
		endif
		case p2_pro_faceoff_bass
		case p2_faceoff_bass
		if (<num_local_players> = 1 && <num_mics> = 0 && <num_drums> = 0 && <num_bass> > 0)
			if (<num_players> = 1 && <num_local_bass> = 1)
				return \{true}
			elseif (<num_players> = 2 && <num_local_bass> = 1 && <num_bass> = 2)
				return \{true}
			elseif (<override_bass_for_invite> = 1 && <num_players> = 1 && <num_local_guitars> = 1)
				SetPlayerInfo <guitar_part_player> part = Bass
				return \{true}
			elseif (<override_bass_for_invite> = 1 && <num_players> = 2 && <num_local_guitars> = 1 && <num_guitars> = 2)
				SetPlayerInfo <guitar_part_player> part = Bass
				return \{true}
			endif
		endif
		case p4_pro_faceoff
		if (<num_local_players> = 2 && <num_players> <= 4 && <num_mics> = 0 && <num_drums> = 0 && <num_guitars> = 2)
			return \{true}
		endif
		case p2_coop
		if (<num_local_players> = 1 && <num_mics> = 0 && <num_drums> = 0 && <num_players> <= 2)
			return \{true}
		endif
		case p4_quickplay
		if (<num_local_players> < 4 && <num_players> <= 4)
			if (<num_guitars> <= 2 && <num_drums> <= 1 && <num_mics> <= 1)
				return \{true}
			endif
		endif
		case p2_pro_faceoff_drums
		case mode_extra_1
		if (<num_local_players> = 1 && <num_mics> = 0 && <num_guitars> = 0)
			if (<num_players> = 1 && <num_local_drums> = 1)
				return \{true}
			elseif (<num_players> = 2 && <num_local_drums> = 1 && <num_drums> = 2)
				return \{true}
			endif
		endif
		case p8_pro_faceoff
		if (<num_local_players> = 4 && <num_mics> = 1 && <num_guitars> = 2 && <num_drums> = 1)
			return \{true}
		endif
		if (<num_local_players> = 3 && <num_mics> = 0 && <num_guitars> = 2 && <num_drums> = 1)
			return \{true}
		endif
		return \{false}
		case p2_career
		return \{false}
		default
		return \{false}
	endswitch
	return \{false}
endscript

script create_intrument_config_warning \{helper_controls_script = online_lobby_setup_helper_controls
		msg_txt = qs("The current instrument setup is not supported for this game mode.")}
	change \{net_no_focus_warning = 1}
	LaunchEvent \{type = unfocus
		target = current_menu}
	create_net_popup title = qs("WARNING") popup_text = <msg_txt>
	if ScreenElementExists \{id = PopupElement}
		PopupElement :Obj_SpawnScriptNow wait_and_kill_config_warning_popup params = {helper_controls_script = <helper_controls_script>}
	endif
endscript

script wait_and_kill_config_warning_popup 
	SetSpawnInstanceLimits \{max = 1
		management = ignore_spawn_request}
	SetScriptCannotPause
	InputHandlerForbid
	Wait \{3.0
		seconds}
	destroy_net_popup
	set_focus_color
	set_unfocus_color
	<helper_controls_script>
	change \{net_no_focus_warning = 0}
	LaunchEvent \{type = focus
		target = current_menu}
	InputHandlerPermit
endscript

script net_quick_create 
	printf \{qs("\L--- net_quick_create")}
	RequireParams \{[
			device_num
		]
		all}
	if (<device_num> = $primary_controller)
		if CheckForSignIn controller_index = <device_num>
			if NOT handle_online_SD_enumeration \{kick_back}
				return
			endif
			change \{disconnected_from_host_client = 0}
			change \{num_matchmaking_tries = 0}
			destroy_online_warning_message
			if IsPs3
				destroy_ps3_chat_warning_message
			endif
			ui_menu_select_sfx
			set_net_ui_to_searching
			change \{net_new_matchmaking_ui_flag = 1}
			change \{net_num_player_settings_ack = 0}
			set_user_values_for_match
			get_custom_match_search_params
			set_network_preferences
			DWCJoinGame <...> join_friends = 0
			SpawnScriptLater \{start_matchmaking_state_machine}
			if CD
				net_create_matchmaking_status_window
			endif
		else
			menu_scroll_end_sound
		endif
	else
		menu_scroll_end_sound
	endif
endscript

script net_custom_search 
	generic_event_choose state = UIstate_net_custom_search data = {device_num = <device_num>}
endscript

script net_wii_friends \{for_invite = 0}
	if (<for_invite> = 1)
		NetOptions :Pref_Get \{name = game_modes}
		if ((<checksum> = p2_pro_faceoff) || (<checksum> = p2_faceoff))
			set_gamemode_by_instrument device_num = <device_num>
		endif
		if NOT is_valid_instrument_config
			create_intrument_config_warning
			return
		endif
	endif
	launch_friends_list for_invite = <for_invite>
endscript

script net_DLC_menu 
	generic_event_choose \{state = UIstate_DLC_menu}
endscript

script set_net_ui_to_searching \{action = HOST}
	begin
	if ScreenElementExists \{id = current_menu}
		break
	endif
	printf \{qs(0x6be160ca)}
	Wait \{1
		frame}
	repeat
	OnlineLobbyInterface :GetTags
	LaunchEvent \{type = unfocus
		target = current_menu}
	Wait \{2
		second}
	create_start_matchmaking_container friends = <friends> friend_name = <friend_name> action = <action>
	<player_slots_menu_id> :Obj_KillSpawnedScript name = update_player_slots_ui
	remove_locals_not_ingame
	<player_slots_menu_id> :GetTags
	GetArraySize \{all_players_checksum}
	i = 0
	begin
	if (<all_players_checksum> [<i>] = empty)
		if ((<i> + 1) = <array_size>)
			printf qs("\Li = %m j = %d") m = <i> d = <j>
			break
		endif
		j = (<i> + 1)
		second_loop = (<array_size> - <j>)
		begin
		if (<all_players_checksum> [<j>] = local_signed_in)
			get_ui_slot_corresponding_controller target_ui_slot = <j>
			GetPlayerInfo (<j> + 1) part
			GetPlayerInfo (<j> + 1) difficulty
			GetPlayerInfo (<j> + 1) lefty_flip
			GetPlayerInfo (<j> + 1) character_id
			GetPlayerInfo (<j> + 1) vocals_highway_view
			add_remove_player_to_net_ui action = remove ui_slot = <j> index = <controller> player_type = local_signed_in
			add_remove_player_to_net_ui action = Add index = <controller> player_type = local_signed_in part = <part>
			get_controller_corresponding_ui_slot controller = <controller>
			if (<ui_slot> != -1)
				SetPlayerInfo (<ui_slot> + 1) difficulty = <difficulty>
				SetPlayerInfo (<ui_slot> + 1) lefty_flip = <lefty_flip>
				SetPlayerInfo (<ui_slot> + 1) character_id = <character_id>
				SetPlayerInfo (<ui_slot> + 1) vocals_highway_view = <vocals_highway_view>
			endif
			<player_slots_menu_id> :GetSingleTag all_players_checksum
			break
		endif
		j = (<j> + 1)
		repeat <second_loop>
	endif
	i = (<i> + 1)
	repeat <array_size>
	remove_empty_slots_from_status_structs
	refresh_player_slots_ui
	set_net_dialog_message \{msg_checksum = start_matchmaking}
endscript

script remove_locals_not_ingame 
	OnlineLobbyInterface :GetTags
	<player_slots_menu_id> :GetTags
	GetArraySize \{all_players_checksum}
	i = 0
	begin
	if (<all_players_checksum> [<i>] = local_not_signed_in)
		get_ui_slot_corresponding_controller target_ui_slot = <i>
		add_remove_player_to_net_ui action = remove ui_slot = <i> index = <controller> player_type = local_not_signed_in
		if GotParam \{one_player}
			return
		endif
	elseif (<all_players_checksum> [<i>] = local_signed_in)
		get_ui_slot_corresponding_controller target_ui_slot = <i>
		if NOT NetSessionFunc func = IsControllerInGame params = {controller = <controller>}
			add_remove_player_to_net_ui action = remove ui_slot = <i> index = <controller> player_type = local_signed_in
			if GotParam \{one_player}
				return
			endif
		endif
	endif
	i = (<i> + 1)
	repeat <array_size>
endscript

script remove_empty_slots_from_status_structs 
	if ScreenElementExists \{id = OnlineLobbyInterface}
		OnlineLobbyInterface :GetTags
		<player_slots_menu_id> :GetTags
		GetArraySize \{all_players_checksum}
		i = 0
		begin
		if (<all_players_checksum> [<i>] = empty)
			FormatText checksumname = player_status 'player%d_status' d = (<i> + 1)
			change structurename = <player_status> is_local_client = 0
		endif
		i = (<i> + 1)
		repeat <array_size>
	endif
endscript

script set_net_ui_to_finished_searching 
	printf \{qs("\Lset_net_ui_to_finished_searching")}
	if ScreenElementExists \{id = OnlineLobbyInterface}
		spawn_player_drop_listeners \{drop_player_script = matchmaking_countdown_drop_player_script
			end_game_script = matchmaking_countdown_end_game_script}
		destroy_searching_ui
		sent_settings_sync = 0
		set_ui_to_final_player_slots
		change \{online_song_choice_id = 0}
		index = ($online_to_setlist_count)
		begin
		FormatText TextName = timer_msg qs("COUNTDOWN TO SETLIST %d") d = <index>
		if ScreenElementExists \{id = OnlineLobbyInterface}
			OnlineLobbyInterface :SE_SetProps net_info_text = (<timer_msg>)
		endif
		if (<index> = 5)
			OnlineLobbyInterface :SetTags \{toggle_allowed = 0}
			set_ui_to_final_player_slots \{locked}
		elseif (<index> < 5 && (<sent_settings_sync> = 0))
			<sent_settings_sync> = 1
			host_start_player_settings_sync
		endif
		if (<index> = 0)
			break
		endif
		index = (<index> - 1)
		Wait \{1
			second}
		repeat
		vocals_distribute_mics
		create_loading_screen
		Wait \{5
			gameframes}
		if NOT ($net_match_dlc_sync_finished = 1)
			if IsPs3
				title = qs("ONLINE")
			else
				title = qs("LOADING")
			endif
			destroy_popup_warning_menu
			create_popup_warning_menu {
				title = <title>
				title_props = {scale = 1.0}
				textblock = {
					text = qs("Syncing downloadable content...")
					pos = (640.0, 380.0)
				}
				no_background
			}
			CreateScreenElement \{type = SpriteElement
				parent = PopupElement
				texture = online_load_wheel
				pos = (654.0, 400.0)
				dims = (128.0, 128.0)
				just = [
					center
					center
				]
				z_priority = 521}
			PopupElement :Obj_SpawnScriptNow animate_online_icon params = {id = <id>}
			wait_time = 0
			begin
			if ($net_match_dlc_sync_finished = 1)
				break
			elseif (<wait_time> > 15)
				KillSpawnedScript \{name = net_match_send_available_items}
				break
			endif
			<wait_time> = (<wait_time> + 1)
			Wait \{1.0
				seconds}
			repeat
			destroy_popup_warning_menu
		endif
		ui_event_get_top
		if GotParam \{is_popup}
			generic_event_replace \{state = uistate_setlist
				data = {
					no_jamsession
				}}
		else
			generic_event_choose \{state = uistate_setlist
				data = {
					no_jamsession
				}}
		endif
	else
		printf \{qs("\Lour matchmaking menu doesn't exist")}
	endif
endscript

script lock_player_parts 
	printf \{qs("\L--- lock_player_parts")}
	if IsHost
		GameMode_GetNumPlayers
		index = 1
		num_bass = [0 0]
		num_guitar = [0 0]
		begin
		GetPlayerInfo <index> part
		GetPlayerInfo <index> team
		if (<part> = guitar || <part> = Bass)
			if (<part> = guitar)
				SetArrayElement ArrayName = num_guitar index = <team> newvalue = (<num_guitar> [<team>] + 1)
				if (<num_guitar> [<team>] > 1)
					SetPlayerInfo <index> part = Bass
				else
					SetPlayerInfo <index> part = guitar
				endif
			elseif (<part> = Bass)
				SetArrayElement ArrayName = num_bass index = <team> newvalue = (<num_bass> [<team>] + 1)
				if (<num_bass> [<team>] > 1)
					SetPlayerInfo <index> part = guitar
				else
					SetPlayerInfo <index> part = Bass
				endif
			endif
		endif
		<index> = (<index> + 1)
		repeat (<num_players>)
		if ScreenElementExists \{id = OnlineLobbyInterface}
			if ($network_game_postgame_lobby = 0)
				OnlineLobbyInterface :GetTags
				set_ui_to_final_player_slots slot = <slot_index> locked
			else
				refresh_player_scores_postgame_container \{locked}
			endif
		endif
	endif
endscript

script set_ui_to_final_player_slots \{slot = 0}
	destroy_player_slots_ui
	OnlineLobbyInterface :GetTags
	GameMode_GetNumPlayers
	<index> = 1
	begin
	GetPlayerInfo <index> net_id_first
	GetPlayerInfo <index> net_id_second
	GetPlayerInfo <index> part
	switch (<part>)
		case guitar
		icon_texture = Logo_Guitar_GrayScale
		case Bass
		icon_texture = Logo_Bass_GrayScale
		case drum
		icon_texture = Logo_Drum_GrayScale
		case Vocals
		icon_texture = Logo_Vocal_GrayScale
	endswitch
	FormatText checksumname = gamertag 'gamertag_%d' d = (<index> - 1)
	name = $<gamertag>
	xuid = [0 0]
	SetArrayElement ArrayName = xuid index = 0 newvalue = (<net_id_first>)
	SetArrayElement ArrayName = xuid index = 1 newvalue = (<net_id_second>)
	color = ($player_slot_team1)
	if NOT GameMode_IsCooperative
		if (<index> > <num_players> / 2)
			color = ($player_slot_team2)
		endif
	endif
	GetPlayerInfo <index> career_earnings
	cash_get_info_from_earnings earnings = <career_earnings>
	GetPlayerInfo <index> controller
	GetPlayerInfo <index> is_local_client
	FormatText TextName = cash_text qs("%d") d = <rank>
	online_lobby_add_player_slot {
		name = <name>
		controller_texture = <icon_texture>
		xuid = <xuid>
		player_slot_rgba = <color>
		parent = <player_slots_menu_id>
		cash_text = <cash_text>
		cash_icon_id = <cash_icon_id>
		controller = <controller>
		is_local_client = <is_local_client>
	}
	<index> = (<index> + 1)
	repeat <num_players>
	clean_up_user_control_helpers
	NetOptions :Pref_Get \{name = game_modes}
	if GotParam \{locked}
		new_event_handlers = [
			{pad_up net_up_down_action params = {action = up}}
			{pad_down net_up_down_action params = {action = down}}
		]
		if isXenon
			add_user_control_helper \{text = qs("VIEW GAMER CARD")
				button = green
				z = 100000}
		endif
	elseif (<checksum> = p4_pro_faceoff || <checksum> = p2_quickplay || <checksum> = p4_quickplay || <checksum> = p8_pro_faceoff)
		new_event_handlers = [
			{pad_up net_up_down_action params = {action = up}}
			{pad_down net_up_down_action params = {action = down}}
			{pad_l1 toggle_guitar_part params = {finished_matchmaking}}
		]
		if isXenon
			add_user_control_helper \{text = qs("VIEW GAMER CARD")
				button = green
				z = 100000}
		endif
		GetActiveControllers
		GetArraySize <active_controllers>
		i = 0
		begin
		if (<active_controllers> [<i>] = 1)
			if NetSessionFunc func = IsControllerInGame params = {controller = <i>}
				get_controller_type controller_index = <i>
				if (<controller_type> = guitar)
					add_user_control_helper text = qs("GUITAR/BASS") button = FRET_ORANGE z = 100000 controller = <i> use_guitar_button = 1
					break
				endif
			endif
		endif
		<i> = (<i> + 1)
		repeat <array_size>
	else
		new_event_handlers = [
			{pad_up net_up_down_action params = {action = up}}
			{pad_down net_up_down_action params = {action = down}}
		]
		if isXenon
			add_user_control_helper \{text = qs("VIEW GAMER CARD")
				button = green
				z = 100000}
		endif
	endif
	SetScreenElementProps {
		id = <player_slots_menu_id>
		event_handlers = []
		replace_handlers
	}
	SetScreenElementProps {
		id = <player_slots_menu_id>
		event_handlers = <new_event_handlers>
		replace_handlers
	}
	OnlineLobbyInterface :SetTags slot_items = <num_players> Menu_items = 0 slot_index = 0 locked_to_players = 1
	LaunchEvent type = focus target = <player_slots_menu_id> data = {child_index = <slot>}
endscript

script online_lobby_add_player_slot \{cash_text = qs("0")
		cash_icon_id = cash_milestone_icon_002}
	if ScreenElementExists \{id = OnlineLobbyInterface}
		OnlineLobbyInterface :GetTags
		CreateScreenElement {
			type = DescInterface
			desc = 'online_lobby_player_slot'
			parent = <parent>
			auto_dims = false
			dims = (450.0, 55.0)
			event_handlers = [
				{focus player_slot_change_focus params = {focus}}
				{unfocus player_slot_change_focus params = {unfocus}}
			]
		}
		if isXenon
			if GotParam \{xuid}
				<id> :SE_SetProps event_handlers = [{pad_choose ui_menu_select_sfx}
					{pad_choose menu_show_gamercard_from_netid params = {net_id = <xuid>}}
				]
				if (<is_local_client> = 0)
					<id> :Obj_SpawnScriptLater update_headset_status params = {obj_id = <id> uid = <xuid>}
				elseif GotParam \{controller}
					if NOT NetSessionFunc func = XenonIsGuest params = {controller_index = (<controller>)}
						<id> :Obj_SpawnScriptLater update_headset_status params = {obj_id = <id> uid = <xuid>}
					endif
				endif
			endif
		endif
		<id> :SE_SetProps {
			player_slot_name_text = <name>
			player_instrument_logo_texture = <controller_texture>
			player_slot_rgba = <player_slot_rgba>
			cash_icon_texture = <cash_icon_id>
			cash_rank_text = <cash_text>
			cash_icon_alpha = 1
		}
		if <id> :Desc_ResolveAlias name = alias_sign_in_button param = signin_id
			<signin_id> :Die
		endif
	endif
endscript

script update_ui_total_players 
	printf \{qs("\Lupdate_ui_total_players")}
	KillSpawnedScript \{name = check_invite_valid}
	KillSpawnedScript \{name = check_player_disconnect}
	KillSpawnedScript \{name = ensure_cancel_start_matchmaking}
	OnlineLobbyInterface :GetTags
	<player_slots_menu_id> :Obj_KillSpawnedScript name = poll_for_controller_change_and_disconnect
	get_local_players_in_game
	num_connecting = (<total_players> - <num_local_players>)
	if (<num_connecting> = 1)
		FormatText TextName = message qs("Found %d player") d = <num_connecting>
	else
		FormatText TextName = message qs("Found %d players") d = <num_connecting>
	endif
	if ScreenElementExists \{id = PopupElement}
		PopupElement :SetProps {
			PopupBody_text = <message>
		}
	endif
	GameMode_GetType
	if (<type> = career)
		printf \{qs("\Lcareer matchmaking is done")}
		get_local_players_in_game
		if (($num_players_in_band = <num_local_players>) && ($num_players_in_band = <total_players>))
			Wait \{1
				second}
			FinalizeJoinProcessLocalOnly
		endif
	else
	endif
	change net_num_players = <total_players>
endscript

script net_msg_update_player_ui 
	printf \{qs("\Lnet_msg_update_player_ui")}
	GameMode_GetType
	if (<type> = career)
		net_add_player_to_career_ui {
			name = <gamertag_string>
			player_num = <player_num>
			net_id_first = <net_id_first>
			net_id_second = <net_id_second>
			local_client = <local_client>
			obj_id = <obj_id>
			part = <part>
			difficulty = <difficulty>
		}
	endif
endscript

script net_msg_update_joining_ui 
	printf \{qs("\Lnet_msg_update_joining_ui")}
	GameMode_GetType
	if (<type> = career)
		if ($net_invites_limbo = 1)
			printf \{qs(0x30ae5bd0)}
			change \{net_invites_limbo = 0}
		endif
		if NOT IsHost
			register_new_progression_atoms \{Career_Band}
			proceed_to_band_lobby
		else
			ui_band_mode_change_menu_focus_all \{focus_type = focus
				local_only}
			get_player_num_from_controller controller_index = ($primary_controller)
			SendStructure callback = net_career_asign_band_leader_icon data_to_send = {player_num = <player_num>}
			if ScreenElementExists \{id = MyInterfaceElement}
				MyInterfaceElement :obj_spawnscript \{net_career_host_finalize_menu_ui}
			endif
		endif
	else
		if ScreenElementExists \{id = OnlineLobbyInterface}
			OnlineLobbyInterface :Obj_SpawnScriptLater \{set_net_ui_to_finished_searching}
		else
			SpawnScriptLater \{set_net_ui_to_finished_searching}
		endif
	endif
endscript

script host_start_player_settings_sync 
	if IsHost
		if ($net_num_player_settings_ack = 0)
			printf \{qs("\L---host_start_player_settings_sync")}
			SendStructure \{callback = player_settings_request
				data_to_send = {
					none
				}}
			i = 1
			num_local_players = 4
			begin
			FormatText checksumname = player_status 'player%d_status' d = <i>
			if ((($<player_status>.is_local_client) = 1) && (($<player_status>.net_obj_id) >= 0))
				change net_num_player_settings_ack = ($net_num_player_settings_ack + 1)
				printf ($net_num_player_settings_ack)
			endif
			i = (<i> + 1)
			repeat <num_local_players>
		endif
	endif
endscript
player_drop_in_setting_sync = 0

script proceed_to_setlist 
	generic_event_choose \{state = uistate_setlist}
endscript

script player_settings_request 
	printf \{qs("\Lplayer_settings_request")}
	GameMode_GetType
	if (<type> = career)
		begin
		if ($net_career_data_sync_done = 0)
			break
		endif
		Wait \{1
			gameframe}
		repeat
	endif
	num_local_players = 4
	player_data = {}
	i = 1
	begin
	FormatText checksumname = player_status 'player%d_status' d = <i>
	if ((($<player_status>.is_local_client) = 1) && (($<player_status>.net_obj_id) >= 0))
		NetOptions :Pref_GetStruct \{name = game_modes}
		switch (<pref_struct>.search_chk)
			case p2_pro_faceoff_bass
			case p2_faceoff_bass
			if ($<player_status>.part = guitar)
				SetPlayerInfo <i> part = Bass
			endif
			case p2_pro_faceoff
			case p2_faceoff
			if ($<player_status>.part = Bass)
				SetPlayerInfo <i> part = guitar
			endif
		endswitch
		AppendStruct {
			struct = player_data
			field = <player_status>
			params = {
				player_difficulty = ($<player_status>.difficulty)
				player_obj_id = ($<player_status>.net_obj_id)
				player_lefty_flip = ($<player_status>.lefty_flip)
				player_part = ($<player_status>.part)
			}
		}
	endif
	i = (<i> + 1)
	repeat <num_local_players>
	if NOT (<type> = career)
		if ScreenElementExists \{id = OnlineLobbyInterface}
			if ($network_game_postgame_lobby = 0)
				OnlineLobbyInterface :GetTags
				set_ui_to_final_player_slots slot = <slot_index> locked
			endif
		endif
	endif
	SendStructure callback = player_settings_request_ack data_to_send = {player_data = <player_data>} to_server
endscript

script player_settings_request_ack 
	printf \{qs("\Lplayer_settings_request_ack")}
	if GotParam \{player_data}
		num_local_players = 4
		i = 1
		begin
		FormatText checksumname = player_status 'player%d_status' d = <i>
		if StructureContains Structure = <player_data> <player_status>
			num_net_players = 8
			j = 1
			begin
			GetPlayerInfo <j> net_obj_id
			if (<net_obj_id> = <player_data>.<player_status>.player_obj_id)
				change net_num_player_settings_ack = ($net_num_player_settings_ack + 1)
				printf ($net_num_player_settings_ack)
				SetPlayerInfo <j> difficulty = (<player_data>.<player_status>.player_difficulty)
				SetPlayerInfo <j> lefty_flip = (<player_data>.<player_status>.player_lefty_flip)
				SetPlayerInfo <j> lefthanded_gems = (<player_data>.<player_status>.player_lefty_flip)
				SetPlayerInfo <j> lefthanded_button_ups = (<player_data>.<player_status>.player_lefty_flip)
				SetPlayerInfo <j> lefthanded_button_ups_flip_save = (<player_data>.<player_status>.player_lefty_flip)
				SetPlayerInfo <j> lefthanded_gems_flip_save = (<player_data>.<player_status>.player_lefty_flip)
				SetPlayerInfo <j> part = (<player_data>.<player_status>.player_part)
			endif
			j = (<j> + 1)
			repeat <num_net_players>
		endif
		i = (<i> + 1)
		repeat <num_local_players>
	endif
	GameMode_GetNumPlayers
	change net_num_players = <num_players>
	if (($net_num_players) = ($net_num_player_settings_ack))
		printf \{qs("\LHost recieved all player's settings.")}
		change \{net_num_player_settings_ack = 0}
		GameMode_GetType
		if (<type> = career)
			net_career_check_instruments
		else
			lock_player_parts
		endif
		num_valid_players = 0
		player_data = {}
		i = 0
		begin
		FormatText checksumname = player_status 'player%d_status' d = (<i> + 1)
		if (($<player_status>.net_obj_id) >= 0)
			AppendStruct {
				struct = player_data
				field = <player_status>
				params = {
					player_difficulty = ($<player_status>.difficulty)
					player_obj_id = ($<player_status>.net_obj_id)
					player_lefty_flip = ($<player_status>.lefty_flip)
					player_part = ($<player_status>.part)
				}
			}
			num_valid_players = (<num_valid_players> + 1)
		endif
		if ($net_num_players = <num_valid_players>)
			break
		endif
		i = (<i> + 1)
		repeat 8
		printf \{qs("\LHost now sending all players' info to everyone")}
		printstruct <player_data>
		SendStructure callback = finish_player_settings_sync data_to_send = {player_data = <player_data>}
		if (<type> = career)
			count = 0
			i = 1
			num_local_players = 4
			begin
			FormatText checksumname = player_status 'player%d_status' d = <i>
			if ((($<player_status>.net_obj_id) >= 0) && (($<player_status>.is_local_client) = 1))
				change net_num_player_settings_ack = (($net_num_player_settings_ack) + 1)
				printf qs("\Lwe currently have %d players locally that are in thte game") d = ($net_num_player_settings_ack)
			endif
			i = (<i> + 1)
			repeat <num_local_players>
			if ScreenElementExists \{id = MyInterfaceElement}
				MyInterfaceElement :obj_spawnscript \{net_career_wait_to_proceed_to_online_play}
			endif
		else
			if ($network_game_postgame_lobby = 0)
				get_local_players_in_game
				GameMode_GetNumPlayers
				if (<num_players> != <num_local_players>)
					net_match_send_available_items
				endif
			endif
		endif
	endif
endscript

script finish_player_settings_sync 
	printf \{qs("\Lfinish_player_settings_sync")}
	printstruct <...>
	if GotParam \{player_data}
		num_net_players = 8
		i = 1
		begin
		FormatText checksumname = player_status 'player%d_status' d = <i>
		if StructureContains Structure = <player_data> <player_status>
			num_net_players = 8
			j = 1
			begin
			GetPlayerInfo <j> net_obj_id
			if (<net_obj_id> = <player_data>.<player_status>.player_obj_id)
				SetPlayerInfo <j> difficulty = (<player_data>.<player_status>.player_difficulty)
				SetPlayerInfo <j> lefty_flip = (<player_data>.<player_status>.player_lefty_flip)
				SetPlayerInfo <j> lefthanded_gems = (<player_data>.<player_status>.player_lefty_flip)
				SetPlayerInfo <j> lefthanded_button_ups = (<player_data>.<player_status>.player_lefty_flip)
				SetPlayerInfo <j> lefthanded_button_ups_flip_save = (<player_data>.<player_status>.player_lefty_flip)
				SetPlayerInfo <j> lefthanded_gems_flip_save = (<player_data>.<player_status>.player_lefty_flip)
				SetPlayerInfo <j> part = (<player_data>.<player_status>.player_part)
			endif
			j = (<j> + 1)
			repeat <num_net_players>
		endif
		i = (<i> + 1)
		repeat <num_net_players>
	endif
	GameMode_GetType
	if (<type> = career)
		if ScreenElementExists \{id = MyInterfaceElement}
			MyInterfaceElement :SetTags \{settings_finalized = 1}
		endif
		count = 0
		i = 1
		num_local_players = 4
		begin
		FormatText checksumname = player_status 'player%d_status' d = <i>
		if ((($<player_status>.net_obj_id) >= 0) && (($<player_status>.is_local_client) = 1))
			count = (<count> + 1)
		endif
		i = (<i> + 1)
		repeat <num_local_players>
		SendStructure callback = finish_player_settings_sync_ack data_to_send = {num_ready = <count>}
	else
		if ScreenElementExists \{id = OnlineLobbyInterface}
			if ($network_game_postgame_lobby = 0)
				OnlineLobbyInterface :GetTags
				get_local_players_in_game
				GameMode_GetNumPlayers
				if (<num_players> != <num_local_players>)
					net_match_send_available_items
				endif
				set_ui_to_final_player_slots slot = <slot_index> locked
			else
				refresh_player_scores_postgame_container \{locked}
			endif
		endif
	endif
endscript

script finish_player_settings_sync_ack 
	GameMode_GetType
	if (<type> = career)
		change net_num_player_settings_ack = (($net_num_player_settings_ack) + <num_ready>)
		printf qs("\Lwe now have %d players in the game") d = ($net_num_player_settings_ack)
	endif
endscript

script set_characters_by_controller 
	player_num = 1
	begin
	GetPlayerInfo <player_num> is_local_client
	if (<is_local_client> = 1)
		GetPlayerInfo <player_num> controller
		GetPlayerInfo <player_num> character_id
		if (0 <= <controller> && <controller> < 4)
			if NetSessionFunc func = IsControllerInGame params = {controller = <controller>}
				get_savegame_from_controller controller = <controller>
				set_band_character_id_globaltag savegame = <savegame> controller = <controller> character_id = <character_id> player = <player_num>
			endif
		endif
	endif
	player_num = (<player_num> + 1)
	repeat 4
endscript

script net_party_host_started_matchmaking 
	printf \{qs("\L--- net_party_host_started_matchmaking")}
	set_characters_by_controller
	GameMode_GetType
	if (<type> = career)
		change \{net_band_mode_menu = lobby}
		change \{net_invites_limbo = 1}
		get_local_players_in_game
		change num_players_in_band = <num_local_players>
		ui_event \{event = menu_change
			data = {
				state = UIstate_band_mode
			}}
	else
		remove_empty_slots_from_status_structs
		change \{net_new_matchmaking_ui_flag = 1}
		LaunchEvent \{type = unfocus
			target = current_menu}
		set_net_dialog_message \{msg_checksum = start_matchmaking}
	endif
endscript

script net_party_attempted_join_result 
	printf \{qs("\L--- net_party_attempted_join_result")}
	RequireParams \{[
			join_result
			join_mode
		]
		all}
	change \{has_invite_join_result_callback_completed = 1}
	if (<join_result> = 1)
		printf \{qs("\LWe were able to join the remote party!")}
		if ChecksumEquals a = <join_mode> b = career_join
			ui_event_block \{event = menu_add
				data = {
					state = uistate_game_mode
					base_name = 'game_mode'
				}}
			ui_event_block \{event = menu_add
				data = {
					state = uistate_group_play
					base_name = 'group_play'
				}}
			change \{game_mode = p4_career}
			change \{net_band_mode_menu = invite}
			net_party_save_off_invite_controllers
			NetOptions :Pref_Choose \{name = game_modes
				checksum = p4_career}
			destroy_loading_screen
			ui_event \{event = menu_change
				data = {
					state = uistate_net_setup
				}}
		else
			change \{game_mode = p2_faceoff}
			ui_event_block \{event = menu_change
				data = {
					state = uistate_net_setup
				}}
		endif
	else
		shut_down_net_play
		printf \{qs("\LWe DID NOT join the remote party!")}
		if IsPs3
			popup_text = qs("Cannot join the online party. Insufficient slots available.")
			if GotParam \{reason}
				if (<reason> = bad_state)
					<popup_text> = qs("Cannot join the online party. Session no longer available.")
				endif
			endif
		else
			popup_text = qs("Cannot join the Xbox LIVE party. Insufficient slots available.")
			if GotParam \{reason}
				if (<reason> = bad_state)
					<popup_text> = qs("Cannot join the Xbox LIVE party. Session no longer available.")
				endif
			endif
		endif
		create_popup_warning_menu {
			title = qs("JOINING")
			textblock = {
				text = <popup_text>
			}
			parent = root_window
			no_background
			options = [
				{
					func = net_party_failed_join_attempt_continue
					text = qs("Continue")
				}
			]
		}
		destroy_loading_screen
	endif
endscript

script net_party_failed_join_attempt_continue 
	destroy_popup_warning_menu
	clean_up_user_control_helpers
	ui_event \{event = menu_refresh
		data = {
			lost_party
		}}
endscript

script net_party_lost_party_connection 
	printf \{qs("\L--- net_party_lost_party_connection")}
	ui_event_get_stack
	if NOT ((<stack> [0].base_name) = 'mainmenu')
		GameMode_GetType
		if (<type> = career)
			wait_for_safe_shutdown
			change \{net_ready_to_start = 1}
			if ui_event_exists_in_stack \{name = 'group_play'}
				printf \{qs(0x2cbfbd37)}
				change \{is_network_game = 0}
				ui_event \{event = menu_back
					data = {
						state = uistate_group_play
					}}
			elseif ui_event_exists_in_stack \{name = 'online'}
				printf \{qs(0x1bd529ce)}
				ui_event \{event = menu_back
					data = {
						state = uistate_online
					}}
			endif
			create_net_popup \{title = qs("GAME OVER")
				popup_text = qs("There are not enough players to continue.")}
			Wait \{3
				seconds}
			destroy_net_popup
		else
			player = 1
			GameMode_GetNumPlayers
			begin
			FormatText checksumname = player_status 'player%p_status' p = <player>
			if ($<player_status>.is_local_client = 0)
				net_clear_player_status player_status = <player_status>
			endif
			<player> = (<player> + 1)
			repeat <num_players>
			ui_event \{event = menu_refresh
				data = {
					lost_party
				}}
		endif
	endif
endscript

script net_party_receive_host_party_info 
	printf \{qs("\L--- net_party_receive_host_party_info")}
endscript

script party_is_full 
	NetSessionFunc \{obj = party
		func = get_party_members}
	GetArraySize <connections>
	if (<array_size> >= 8)
		return \{true}
	else
		return \{false}
	endif
endscript

script ui_slots_are_full 
	if ScreenElementExists \{id = OnlineLobbyInterface}
		OnlineLobbyInterface :GetTags
		if ScreenElementExists id = <player_slots_menu_id>
			<player_slots_menu_id> :GetTags
			GetArraySize <all_players_checksum>
			if (<array_size> > 0)
				index = 0
				begin
				if (<all_players_checksum> [<index>] = empty)
					return \{false}
				endif
				index = (<index> + 1)
				repeat <array_size>
			endif
		endif
	endif
	return \{true}
endscript

script menu_net_matchmaking_init 
	printf \{qs("\L--- menu_net_matchmaking_init")}
	printf qs("\LCreating party session with controller %d") d = ($primary_controller)
	NetSessionFunc {
		obj = party
		func = create_party_session
		params = {
			controller_index = ($primary_controller)
		}
	}
	NetSessionFunc \{obj = party
		func = set_joiner_mode
		params = {
			mode = online_menu
		}}
endscript

script net_party_debug_dump 
	printf \{qs("\L--- net_party_debug_dump")}
	NetSessionFunc \{obj = party
		func = get_party_members}
	printstruct <...>
endscript

script menu_net_matchmaking_deinit 
	printf \{qs("\L--- menu_net_matchmaking_deinit")}
	NetSessionFunc \{obj = party
		func = stop_party_session}
endscript
temp_net_id = [
	{
		net_id_first = 0
		net_id_second = 0
		name = qs("")
	}
	{
		net_id_first = 0
		net_id_second = 0
		name = qs("")
	}
	{
		net_id_first = 0
		net_id_second = 0
		name = qs("")
	}
	{
		net_id_first = 0
		net_id_second = 0
		name = qs("")
	}
	{
		net_id_first = 0
		net_id_second = 0
		name = qs("")
	}
	{
		net_id_first = 0
		net_id_second = 0
		name = qs("")
	}
	{
		net_id_first = 0
		net_id_second = 0
		name = qs("")
	}
]

script clear_temp_net_id_array 
	change \{temp_net_id = [
			{
				net_id_first = 0
				net_id_second = 0
				name = qs("")
			}
			{
				net_id_first = 0
				net_id_second = 0
				name = qs("")
			}
			{
				net_id_first = 0
				net_id_second = 0
				name = qs("")
			}
			{
				net_id_first = 0
				net_id_second = 0
				name = qs("")
			}
			{
				net_id_first = 0
				net_id_second = 0
				name = qs("")
			}
			{
				net_id_first = 0
				net_id_second = 0
				name = qs("")
			}
			{
				net_id_first = 0
				net_id_second = 0
				name = qs("")
			}
		]}
endscript

script net_party_save_off_invite_controllers 
	printf \{qs("\L--- net_party_save_off_invite_controllers")}
	get_local_players_in_game
	GetArraySize \{local_players}
	if (<array_size> > 0)
		i = 0
		begin
		if ((<local_players> [<i>]) = 1)
			GetNetID controller_index = <i>
			NetSessionFunc func = get_gamertag params = {controller = <i>}
			SetArrayElement {
				GlobalArray
				ArrayName = temp_net_id
				index = <i>
				newvalue = {
					net_id_first = <net_id_first>
					net_id_second = <net_id_second>
					name = <name>
				}
			}
		endif
		i = (<i> + 1)
		repeat <array_size>
	endif
endscript

script start_friendslist 
	printf \{qs("\L-- start_friendslist")}
	if NOT ScreenElementExists \{id = FriendsListInterface}
		LaunchEvent \{type = unfocus
			target = current_menu}
		SoundEvent \{event = Online_Panel_In}
		ui_create_friends_list device_num = <device_num> exit_script = online_lobby_transition_in
	endif
endscript

script start_net_preferences 
	is_controller_online controller_index = <device_num>
	if (<online> = 1)
		if NOT ScreenElementExists \{id = NetPrefInterface}
			LaunchEvent \{type = unfocus
				target = current_menu}
			SoundEvent \{event = Online_Panel_In}
			ui_create_net_preferences device_num = <device_num> exit_script = online_lobby_transition_in
		endif
	endif
endscript

script toggle_guitar_part 
	printf \{qs("\L--- toggle_guitar_part")}
	OnlineLobbyInterface :GetSingleTag \{toggle_allowed}
	if (<toggle_allowed> = 0)
		return
	endif
	RequireParams \{[
			device_num
		]
		all}
	info_index = 1
	index = 1
	begin
	GetPlayerInfo <index> controller
	if (<device_num> = <controller>)
		<info_index> = <index>
		break
	endif
	index = (<index> + 1)
	repeat 8
	get_controller_type controller_index = <device_num>
	if (<controller_type> = guitar)
		GetPlayerInfo <info_index> part
		SoundEvent \{event = Online_Instrument_Change}
		if (<part> = guitar)
			SetPlayerInfo <info_index> part = Bass
			if GotParam \{finished_matchmaking}
				GetPlayerInfo <info_index> net_id_first
				GetPlayerInfo <info_index> net_id_second
				FormatText checksumname = gamertag 'gamertag_%d' d = (<index> - 1)
				SendStructure callback = update_player_part data_to_send = {first_id = <net_id_first> second_id = <net_id_second> name = ($<gamertag>) part = Bass}
				update_player_part first_id = <net_id_first> second_id = <net_id_second> name = ($<gamertag>) part = Bass
			else
				refresh_player_slots_ui
			endif
		elseif (<part> = Bass)
			SetPlayerInfo <info_index> part = guitar
			if GotParam \{finished_matchmaking}
				GetPlayerInfo <info_index> net_id_first
				GetPlayerInfo <info_index> net_id_second
				FormatText checksumname = gamertag 'gamertag_%d' d = (<index> - 1)
				SendStructure callback = update_player_part data_to_send = {first_id = <net_id_first> second_id = <net_id_second> name = ($<gamertag>) part = guitar}
				update_player_part first_id = <net_id_first> second_id = <net_id_second> name = ($<gamertag>) part = guitar
			else
				refresh_player_slots_ui
			endif
		endif
	endif
endscript

script update_player_part 
	if IsHost
		SendStructure callback = update_player_part data_to_send = <...>
	endif
	found = 0
	info_index = 1
	begin
	GetPlayerInfo <info_index> net_id_first
	GetPlayerInfo <info_index> net_id_second
	FormatText checksumname = gamertag 'gamertag_%d' d = (<info_index> - 1)
	if ((<net_id_first> = <first_id>) && (<net_id_second> = <second_id>))
		if isXenon
			<found> = 1
			break
		elseif LocalizedStringEquals a = <name> b = ($<gamertag>)
			<found> = 1
			break
		endif
	endif
	info_index = (<info_index> + 1)
	repeat 8
	if (<found> = 1)
		SetPlayerInfo <info_index> part = <part>
		if ScreenElementExists \{id = OnlineLobbyInterface}
			OnlineLobbyInterface :GetTags
			set_ui_to_final_player_slots slot = <slot_index>
		endif
	endif
endscript

script ps3_display_invites_received 
	NetSessionFunc \{func = DisplayAndAcceptInvites
		params = {
			callback = ps3_invite_callback
		}}
endscript

script ps3_invite_callback 
	printf \{qs("\L----ps3_invite_callback")}
endscript

script matchmaking_countdown_end_game_script 
	SetSpawnInstanceLimits \{max = 1
		management = ignore_spawn_request}
	wait_for_safe_shutdown
	ui_event_wait_for_safe
	if ScreenElementExists \{id = OnlineLobbyInterface}
		OnlineLobbyInterface :Obj_KillSpawnedScript \{name = set_net_ui_to_finished_searching}
		KillSpawnedScript \{name = set_net_ui_to_finished_searching}
		if OnlineLobbyInterface :Desc_ResolveAlias \{name = alias_online_lobby_right_side}
			if <resolved_id> :Desc_ResolveAlias name = alias_player_slots_menu
				LaunchEvent type = unfocus target = <player_slots_menu>
			endif
		endif
	endif
	create_net_popup \{title = qs("GAME OVER")
		popup_text = qs("A player has left the game. There are not enough players to continue.")}
	Wait \{3
		seconds}
	destroy_net_popup
	quit_network_game
	ui_event_get_top
	if NOT (<base_name> = 'online')
		ui_event_block \{event = menu_back
			state = uistate_online}
	endif
	refresh_online_lobby
endscript

script matchmaking_countdown_drop_player_script 
	printf \{qs("\Lmatchmaking_countdown_drop_player_script")}
	matchmaking_countdown_end_game_script <...>
endscript

script print_net_ui_status 
	OnlineLobbyInterface :GetTags
	<player_slots_menu_id> :GetTags
	printstruct <...>
endscript

script print_current_net_prefs 
	NetOptions :Pref_Get \{name = game_modes}
	printstruct <...>
	NetOptions :Pref_Get \{name = ranked}
	printstruct <...>
endscript

script check_signin_wrapper 
	printstruct <...>
	if CheckForSignIn local controller controller_index = <device_num>
		NetSessionFunc \{func = showsigninui
			params = {
				convert_offline_to_guest
			}}
	else
		NetSessionFunc \{func = ShowSignInUI4Pane
			params = {
				online_only
			}}
	endif
	wait_for_blade_complete
	if CheckForSignIn controller_index = <device_num>
		printf \{qs("\Lwe should run our passed in script now")}
	else
		if isXenon
			if CheckForSignIn local controller controller_index = <device_num>
				NetSessionFunc \{func = showsigninui
					params = {
						convert_offline_to_guest
					}}
			else
				NetSessionFunc \{func = ShowSignInUI4Pane
					params = {
						online_only
					}}
			endif
			wait_for_blade_complete
		endif
	endif
endscript

script debug_4player_signin 
	if isXenon
		NetSessionFunc \{func = ShowSignInUI4Pane}
		wait_for_blade_complete
	endif
endscript

script print_player_status_structs_net_info 
	printf \{qs("\L----print_player_status_structs_net_info")}
	i = 1
	begin
	FormatText checksumname = player_status 'player%d_status' d = <i>
	FormatText checksumname = gamertag 'gamertag_%i' i = (<i> - 1)
	name = $<gamertag>
	printf <player_status>
	printf qs("\Lis_local_client = %d") d = ($<player_status>.is_local_client)
	printf qs("\Lnet_id_first = %d") d = ($<player_status>.net_id_first)
	printf qs("\Lnet_id_second = %d") d = ($<player_status>.net_id_second)
	printf qs("\Lgamertag - %g") g = <name>
	printf qs("\Lobj_id = %d") d = ($<player_status>.net_obj_id)
	printf ($<player_status>.part)
	printf ($<player_status>.net_difficulty)
	printf ($<player_status>.controller)
	printf ($<player_status>.career_earnings)
	i = (<i> + 1)
	repeat 8
endscript

script adjust_highlight_z \{z_pri = 100}
	printf qs("\LAdjust highlight to new z = %s") s = <z_pri>
	if OnlineLobbyInterface :Desc_ResolveAlias \{name = alias_highlight
			param = Highlight_bars}
		<Highlight_bars> :SE_SetProps z_priority = <z_pri>
		ResolveScreenElementId id = [
			{id = <Highlight_bars>}
			{local_id = highlight_scribble_01}
		]
		<resolved_id> :SE_SetProps z_priority = (<z_pri> + 0.1)
		ResolveScreenElementId id = [
			{id = <Highlight_bars>}
			{local_id = highlight_scribble_02}
		]
		<resolved_id> :SE_SetProps z_priority = (<z_pri> + 0.1)
		ResolveScreenElementId id = [
			{id = <Highlight_bars>}
			{local_id = highlight_scribble_03}
		]
		<resolved_id> :SE_SetProps z_priority = (<z_pri> + 0.1)
	endif
endscript

script online_lobby_pad_choose_wrapper 
	RequireParams \{[
			device_num
			pad_choose_script
		]
		all}
	printf qs(0x37917242) d = <device_num>
	is_controller_online controller_index = <device_num>
	if (<online> = 0)
		printf qs(0xf825f1f2) d = <device_num>
	else
		<pad_choose_script> <...>
	endif
endscript

script is_controller_online 
	RequireParams \{[
			controller_index
		]
		all}
	FormatText checksumname = online_controller 'controller%d_wants_online' d = <controller_index>
	return online = ($<online_controller>)
endscript

script log_out_of_dwc 
	leave_net_main_menu \{device_num = $primary_controller}
	LogOut
endscript

script start_matchmaking_state_machine 
	Wait \{0.1
		seconds}
	begin
	if NOT NetSessionFunc \{obj = session
			func = is_matchmaking_active}
		printf \{qs("\LScript detected matchmaking finished!")}
		break
	endif
	NetSessionFunc \{obj = session
		func = get_matchmaking_status}
	if NOT IsDwcInPotentiallyBlockingCall
		if (<hosting_time_left> > 22)
			if (<state> = eSEARCHING)
				printf \{qs(0xb24bfaa0)}
				cancel_join_server
				set_user_values_for_match
				setup_and_post_game device_num = <device_num>
				printf \{qs(0x7c83f0e4)}
			else
				printf \{qs(0x96fee678)}
				quit_network_game
				get_custom_match_search_params
				set_network_preferences
				DWCJoinGame <...> join_friends = 0
				change num_matchmaking_tries = ($num_matchmaking_tries + 1)
				printf \{qs(0x0884516b)}
				printf ($num_matchmaking_tries)
			endif
		endif
	endif
	Wait \{0.1
		seconds}
	repeat
endscript

script start_invite_matchmaking \{action = HOST}
	NetOptions :Pref_Get \{name = game_modes}
	printf \{qs(0xff66475e)}
	printstruct <...>
	if is_valid_instrument_config
		if NOT handle_online_SD_enumeration \{kick_back
				invite}
			return
		endif
		if (<action> = HOST)
			printf \{qs(0x7cdfddf5)}
			set_net_ui_to_searching friends = HOST friend_name = <friend_name> action = HOST
			set_net_dialog_message \{msg_checksum = friend_matchmaking}
			change \{net_new_matchmaking_ui_flag = 1}
			set_user_values_for_match
			get_custom_match_search_params
			set_network_preferences
			post_network_game controller = <device_num> who_can_join = friends friend_index = <friend_index>
			SpawnScript \{check_player_disconnect}
			OnlineLobbyInterface :GetTags
			<player_slots_menu_id> :Obj_SpawnScriptNow poll_for_controller_change_and_disconnect
		else
			printf \{qs(0x4046259a)}
			set_net_ui_to_searching friends = CLIENT friend_name = <friend_name> action = join
			change \{net_new_matchmaking_ui_flag = 1}
			set_user_values_for_match
			get_custom_match_search_params
			set_network_preferences
			DWCJoinGame <...> join_friends = 1 friend_index = <friend_index>
			SpawnScript check_invite_valid params = {friend_index = <friend_index>}
			OnlineLobbyInterface :GetTags
			<player_slots_menu_id> :Obj_SpawnScriptNow poll_for_controller_change_and_disconnect
		endif
	else
		menu_scroll_end_sound
		create_intrument_config_warning
	endif
endscript

script get_instruments_for_career_mode 
	i = 0
	num_guitars = 0
	drums_present = 0
	mic_present = 0
	begin
	if NetSessionFunc func = IsControllerInGame params = {controller = <i>}
		get_controller_type controller_index = <i>
		printf qs(0x84de2289) d = <controller_type>
		switch <controller_type>
			case guitar
			num_guitars = (<num_guitars> + 1)
			case drum
			drums_present = 1
			case Vocals
			mic_present = 1
		endswitch
	endif
	i = (<i> + 1)
	repeat 4
	return {
		num_guitars = <num_guitars>
		drums_present = <drums_present>
		mic_present = <mic_present>
	}
endscript
SD_SongStruct_Valid = 0
SD_Enumeration_Continue = 0

script SD_Enumeration_Do_Continue 
	change \{SD_Enumeration_Continue = 1}
	destroy_generic_popup
endscript

script handle_online_SD_enumeration 
	printf \{'---handle_online_SD_enumeration'}
	CNTSDCardWasEjected
	change \{SD_SongStruct = {
		}}
	change \{SD_SongStruct_Valid = 0}
	if NOT CNTSDIsCardPresent
		return \{true}
	endif
	if CNTSDIsCardUsable
		CNTSDGetContentIndices
		if NOT GotParam \{error}
			CNTSDCountSDSongs
			if (<SD_Song_Count> > $DLC_Max_Songs_On_SD)
				FormatText TextName = error qs(0x1cd32936) d = ($DLC_Max_Songs_On_SD)
			endif
			if NOT GotParam \{error}
				CNTSDGetCatalogStatus
				if (<catalog_status> = wrong_wii)
					<error> = (qs(0x9693d484))
				endif
			endif
		endif
		if GotParam \{error}
			<index_array> = []
		endif
		GetArraySize \{GH4_download_songlist
			GlobalArray}
		<max_content_index> = (<array_size> + 1)
		printf '--gh4_download_songlist len=%a' a = <array_size>
		GetArraySize <index_array>
		if (<array_size> > 0)
			<index> = 0
			begin
			<song_index> = (<index_array> [<index>])
			if (<song_index> > <max_content_index>)
				change \{SD_SongStruct_Valid = 0}
				change \{SD_SongStruct = {
					}}
				<error> = qs(0x9c14e8d4)
				break
			endif
			if (<song_index> > 1)
				CNTGetFlags index = <song_index>
				if (<flag_owned> = true && <flag_present> = false && <flag_corrupt> = false)
					FormatText checksumname = song_checksum 'dlc%d' d = <song_index>
					change \{SD_SongStruct_Valid = 1}
					change SD_SongStruct = (($SD_SongStruct) + {<song_checksum>})
				endif
			endif
			<index> = (<index> + 1)
			repeat <array_size>
		endif
	endif
	if CNTSDCardWasEjected
		<error> = (qs(0x87c9b5d7))
		<kick_back> = 1
		change \{SD_SongStruct_Valid = 0}
		change \{SD_SongStruct = {
			}}
	endif
	if NOT GotParam \{error}
		printstruct ($SD_SongStruct)
		if ($SD_SongStruct_Valid = 0)
			return \{true}
		elseif SD_CacheSizeCheck
			return \{true}
		endif
		if GotParam \{error_include_blocks}
			FormatText TextName = error <error> d = <blocks>
		endif
	endif
	change \{SD_SongStruct_Valid = 0}
	if GotParam \{error_SD_Corrupt_From_Usable}
		<error> = (qs(0x3db066b9))
	endif
	if GotParam \{error_include_name}
		FormatText TextName = error <error> s = qs(0x9c331616)
	endif
	change \{SD_Enumeration_Continue = 0}
	if GotParam \{kick_back}
		if got \{param
				invite}
			SetButtonEventMappings \{unblock_menu_input}
		endif
		FormatText TextName = errorText qs(0xdb9ce3ff) s = <error>
		create_new_generic_popup {
			popup_type = error_menu
			text = <errorText>
			error_func = destroy_generic_popup
		}
	else
		FormatText TextName = errorText qs(0xf3d5afc2) s = <error>
		<options> = [
			{
				func = SD_Enumeration_Do_Continue
				text = qs("Continue")
			}
			{
				func = destroy_generic_popup
				text = qs("Cancel")
			}
		]
		create_new_generic_popup {
			popup_type = message_options
			back_script = destroy_generic_popup
			title = qs("ERROR")
			text = <errorText>
			options = <options>
			title_effect
		}
	endif
	begin
	if NOT ScreenElementExists \{id = Generic_PopupElement}
		break
	endif
	WaitOneGameFrame
	repeat
	if ($SD_Enumeration_Continue = 1)
		return \{true}
	else
		return \{false}
	endif
endscript
