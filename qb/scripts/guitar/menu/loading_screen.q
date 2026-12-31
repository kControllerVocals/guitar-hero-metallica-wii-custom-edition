gPakFile = ''
should_disable_VV_hack_that_messes_up_loading_screen = 0
loading_screen_should_display = false
should_restore_home_button = true
g_loading_screen_disabled_input = false
g_created_via_empty_path = 0
loading_screen_tips = [
	qs(0x8387d77c)
	qs(0x8387d77c)
	qs(0x7c0d7446)
	qs(0x7c0d7446)
	qs(0x3624ba2b)
	qs(0x3624ba2b)
	qs(0x6c6b4fff)
	qs(0x8a9f2a5b)
	qs(0xf7656a82)
	qs(0xc72fc9ea)
	qs(0x3204111f)
	qs(0xc726d351)
	qs(0x82be3076)
	qs(0x9718b7ad)
	qs(0x5d400e15)
	qs(0x621b7e2f)
	qs(0xae26ffb9)
	qs(0x0e7715a1)
]
loading_screen_tips_guitar = [
	qs("Try holding down the button before the note reaches the strike line.")
	qs("For a long string of notes, try alternating the strum bar up and down.")
	qs("You can look even cooler tap strumming with the neck slider.")
	qs("Use a combination of tap wah and whammy to earn maximum cash.")
	qs("Slide your hand on the neck slider during long sustained notes to make a wah effect.")
	qs("It's cool to use both hands on the fret buttons during complex parts.  It's even cooler to use your feet!")
]
loading_screen_tips_drum = [
	qs(0xa3aace6b)
	qs(0xef1bffec)
	qs(0xa731cc67)
	qs(0x531a838f)
]
loading_screen_tips_vocals = [
	qs("Deep voice?  No problem.  Sing the song in any octave and you will be scored the same.")
	qs("Tip: Move away from the mic to breathe.")
	qs("Feel free to freestyle your own lyrics as long as they're on-time and on-pitch.")
	qs("Just like a real rock singer, enunciation doesn't really matter.  Pitch and timing are the most important things.")
	qs("Watch for glowing freeform sections - sing anything you want to the song's beat and pitch to earn bonus points.")
	qs("Bring the hype! When you see hands appear on the vocal highway, shout out to the crowd to boost your rock meter!")
]
loading_screen_tips_bass = [
	qs("Have you seen that bar in the middle of the highway?  That's an open strum.  Hit it by strumming without holding buttons.")
	qs("Try holding down the button before the note reaches the strike line.")
	qs("For a long string of notes, try alternating the strum bar up and down.")
]
loading_screen_tips_band = [
	qs("You're all in this together.  Once Star Power is ready, anybody in your band can activate it.")
	qs("Hitting note streaks together as a band will give the band a score bonus.")
	qs("If one of your bandmates is struggling they can pull from the Star Power meter to help themselves.")
	qs("When your highway edges glow brighter you're on a note streak. If your bandmates join you, you'll score bonus points.")
]
loading_screen_tips_jam = [
	qs(0x159e3e8e)
	qs(0x03ef2e43)
	qs(0xc6076817)
	qs(0x15072100)
	qs(0x79062d31)
]
loading_screen_tips_leaderboard = [
	qs("Are you the best around?  Is nothing gonna ever keep you down?")
	qs("Each song in the game has a leaderboard for each instrument, and for band play.")
	qs("Any time you download a new song you will be able to post a score onto that song's leaderboard.")
	qs("Get your personal Guitar Hero stats on the web. Visit community.guitarhero.com to find out how!")
]
loading_screen_destroy_state = 'none'
loading_screen_ready = 0

script create_loading_screen \{mode = play_song
		jam_mode = 0
		force_predisplay = 1
		extra_wait = 0
		heap = heap_bink}
	printscriptinfo \{'create_loading_screen'}
	change \{loading_screen_ready = 1}
	if NOT GotParam \{keep_menu_music}
		Menu_Music_Off \{setflag = 1}
	endif
	disable_pause
	if ($is_changing_levels = 1)
		return
	endif
	change \{is_changing_levels = 1}
	if ($guitar_motion_enable_test = 1)
		return
	endif
	if ($should_display_loading_screen = true)
		return
	endif
	change \{loading_screen_should_display = true}
	if ScreenElementExists \{id = loading_screen_container}
		return
	endif
	if ($g_loading_screen_disabled_input = false)
		change \{g_loading_screen_disabled_input = true}
		InputHandlerForbid
		ui_fx_forbid
	endif
	mark_unsafe_for_shutdown
	desc = 'loading'
	change \{gPakFile = 'pak/ui/loading_screen.pak'}
	loading_text = qs("LOADING...")
	if (($invite_controller > -1) || ($signin_change_happening = 1))
	else
		if (($game_mode) = p1_career)
			if NOT progression_check_intro_complete
				<part> = ($player1_status.part)
				switch <part>
					case guitar
					case Bass
					desc = 'instruction_loading_guitar'
					change \{gPakFile = 'pak/ui/instruction_loading_screen_guitar.pak'}
					case drum
					desc = 'instruction_loading_drums'
					change \{gPakFile = 'pak/ui/instruction_loading_screen_drums.pak'}
					case Vocals
					desc = 'instruction_loading_vocals'
					change \{gPakFile = 'pak/ui/instruction_loading_screen_vocals.pak'}
				endswitch
				green_text = qs("Continue")
				red_text = qs("Back")
			endif
		elseif ((($game_mode) = p2_career) || (($game_mode) = p3_career) || (($game_mode) = p4_career))
			if NOT progression_check_intro_complete
				desc = 'instruction_loading_band'
				change \{gPakFile = 'pak/ui/instruction_loading_screen_band.pak'}
			endif
		elseif ($game_mode = p4_pro_faceoff)
			desc = 'loading_online'
			change \{gPakFile = 'pak/ui/loading_online.pak'}
		endif
	endif
	GetRandomValue \{name = global_or_not
		a = 0
		b = 2
		Integer}
	if (<global_or_not> = 1)
		<tips_array> = ($loading_screen_tips)
	else
		if (<jam_mode> = 1)
			<tips_array> = ($loading_screen_tips_jam)
		elseif GotParam \{leaderboard}
			<tips_array> = ($loading_screen_tips_leaderboard)
		elseif ($current_num_players = 1)
			<part> = ($player1_status.part)
			switch <part>
				case guitar
				<tips_array> = ($loading_screen_tips_guitar)
				case drum
				<tips_array> = ($loading_screen_tips_drum)
				case Vocals
				<tips_array> = ($loading_screen_tips_vocals)
				case Bass
				<tips_array> = ($loading_screen_tips_bass)
				default
				<tips_array> = ($loading_screen_tips_guitar)
			endswitch
		else
			if (($game_mode = p2_battle) || ($game_mode = p2_faceoff) || ($game_mode = p2_pro_faceoff))
				<tips_array> = ($loading_screen_tips)
			else
				<tips_array> = ($loading_screen_tips_band)
			endif
		endif
	endif
	if GotParam \{leaderboard}
		loading_text = qs("SEARCHING...")
	endif
	GetArraySize <tips_array>
	GetRandomValue name = rand_num a = 0 b = (<array_size> - 1) Integer
	rand_tip = (<tips_array> [<rand_num>])
	if ScreenElementExists \{id = loading_screen_container}
		DestroyScreenElement \{id = loading_screen_container}
	endif
	if IsPakLoaded \{$gPakFile
			heap = BottomUpHeap}
		UnloadPak \{$gPakFile
			heap = BottomUpHeap}
		begin
		if NOT IsPakLoaded \{$gPakFile
				heap = BottomUpHeap}
			break
		endif
		Wait \{0.5
			seconds}
		repeat
	endif
	LoadPak \{$gPakFile
		heap = BottomUpHeap}
	change \{should_disable_VV_hack_that_messes_up_loading_screen = 1}
	CreateScreenElement {
		type = DescInterface
		parent = root_window
		desc = <desc>
		id = loading_screen_container
		z_priority = 500000
		tip_text = <rand_tip>
	}
	if GotParam \{destroy_state}
		change loading_screen_destroy_state = <destroy_state>
	else
		change \{loading_screen_destroy_state = 'none'}
	endif
	spawnscriptnow create_loading_screen_spawned params = {mode = <mode> jam_mode = <jam_mode> force_predisplay = <force_predisplay> extra_wait = <extra_wait> heap = <heap>}
	if GotParam \{Wait}
		begin
		if NOT ScriptIsRunning \{create_loading_screen_spawned}
			break
		endif
		WaitOneGameFrame
		repeat
	endif
endscript

script create_loading_screen_spawned 
	RequireParams \{[
			heap
		]
		all}
	if (<extra_wait> > 0)
		Wait <extra_wait> gameframes
	endif
	if (<mode> = restart_song || <force_predisplay> = 1)
		change \{loading_screen_ready = 0}
		Wait \{4
			gameframes}
		wait_for_rendering \{destroy = 0}
		if (<abort> = true)
			return
		endif
		wii_create_animated_loading_elements heap = <heap>
	elseif (<jam_mode> = 1)
		SpawnScript \{menu_complete_transition
			params = {
				jam_mode
			}}
		return
	endif
endscript

script menu_complete_transition 
	if ($loading_screen_ready = 1)
		if GotParam \{jam_mode}
			Wait \{2
				gameframes}
		endif
		PreDisplayLoadingScreen \{num_anim_frames = 8
			anim_paths = [
				'images/LoadingScreens/loading_animation%d.img.ngc'
			]
			x = [
				[
					-3.2
				]
			]
			y = [
				[
					64
				]
			]
			w = [
				[
					260
				]
			]
			h = [
				[
					369
				]
			]}
		change \{loading_screen_ready = 0}
	endif
endscript

script destroy_loading_screen \{force = 0}
	printscriptinfo \{'destroy_loading_screen'}
	change \{loading_screen_ready = 0}
	change \{loading_screen_should_display = false}
	if (<force> = 0)
		if NOT ($loading_screen_destroy_state = 'none')
			ui_event_get_top
			if NOT ($loading_screen_destroy_state = <base_name>)
				return
			endif
		endif
	endif
	if ScreenElementExists \{id = loading_screen_container}
		printf \{qs("\LHit")
			channel = movie}
		if NOT ScriptIsRunning \{destroy_loading_screen_spawned}
			loading_screen_container :obj_spawnscript destroy_loading_screen_spawned params = <...>
		endif
	else
		if ($g_created_via_empty_path = 1)
			startrendering \{reason = loading_screen}
		endif
	endif
	change \{g_created_via_empty_path = 0}
	if ($playing_song = 0 || $end_credits = 1)
		change \{is_changing_levels = 0}
	endif
	change \{is_changing_levels = 0}
	mark_safe_for_shutdown
	fadetoblack \{off
		time = 0
		no_wait}
	if ($g_loading_screen_disabled_input = true)
		change \{g_loading_screen_disabled_input = false}
		ui_fx_permit
		InputHandlerPermit
	endif
endscript

script destroy_loading_screen_spawned \{time = 0.1}
	if ($playing_song = 1)
		Wait \{4
			gameframes}
	endif
	wait_for_rendering \{destroy = 1}
	if (<abort> = true)
		return
	endif
	get_home_button_allowed
	if (<disabled> = 0)
		change \{should_restore_home_button = true}
	else
		change \{should_restore_home_button = false}
	endif
	set_home_button_notallowed
	Hideloadingscreen
	UnloadPak \{$gPakFile}
	change \{gPakFile = ''}
	GetTags
	stoprendering \{reason = loading_screen}
	SE_SetProps \{alpha = 0}
	startrendering \{reason = loading_screen}
	if NOT GotParam \{no_render}
		hide_glitch \{num_frames = 5}
	endif
	Die
	if ($should_restore_home_button = true)
		set_home_button_allowed
	endif
	change \{should_disable_VV_hack_that_messes_up_loading_screen = 0}
endscript

script guarantee_no_loading_screen 
	if loading_screen_exists
		destroy_loading_screen \{force = 1}
		begin
		if NOT loading_screen_exists
			break
		endif
		Wait \{1
			gameframe}
		repeat
	endif
endscript

script refresh_screen 
	destroy_loading_screen
	begin
	if NOT ScreenElementExists \{id = loading_screen_container}
		break
	endif
	Wait \{1
		gameframe}
	repeat
	create_loading_screen
endscript

script loading_screen_exists 
	if main_loading_screen_exists
		return \{true}
	endif
	return \{false}
endscript

script main_loading_screen_exists 
	if ScreenElementExists \{id = loading_screen_container}
		return \{true}
	endif
	return \{false}
endscript

script any_loading_screen_exists 
	if main_loading_screen_exists
		return \{true}
	endif
	if is_mini_loading_screen_visible
		return \{true}
	endif
	return \{false}
endscript

script wait_for_rendering 
	render_count = 0
	begin
	if NOT ScreenElementExists \{id = loading_screen_container}
		return \{abort = true}
	endif
	if ($loading_screen_should_display = false)
		if (<destroy> = 0)
			return \{abort = true}
		endif
	endif
	if ($loading_screen_should_display = true)
		if (<destroy> != 0)
			return \{abort = true}
		endif
	endif
	if RenderingEnabled
		render_count = (<render_count> + 1)
		if (<render_count> > 2)
			return \{abort = false}
		endif
	else
		<render_count> = 0
	endif
	Wait \{1
		gameframe}
	repeat
endscript

script wii_create_animated_loading_elements 
	RequireParams \{[
			heap
		]
		all}
	if progression_check_intro_complete
		progression_complete = true
	else
		progression_complete = false
	endif
	if ((($game_mode) = p1_career) && (<progression_complete> = false))
		PreDisplayLoadingScreen {
			num_anim_frames = 5
			anim_paths = ['images/LoadingScreens/instruction_loading_animation%d.img.ngc']
			x = [[65.3 , 123 , 175 , 229.5 , 280.5]]
			y = [[314.21103 , 319.811 , 320.43298 , 323.544 , 326.033]]
			w = [[35 , 35 , 35 , 35 , 35]]
			h = [[41.687 , 41.687 , 41.687 , 41.687 , 41.687]]
			heap = <heap>
		}
	elseif (((($game_mode) = p2_career) || (($game_mode) = p3_career) || (($game_mode) = p4_career)) && (<progression_complete> = false))
		PreDisplayLoadingScreen {
			num_anim_frames = 4
			anim_paths = [
				'images/LoadingScreens/instruction_band_guitar_animation%d.img.ngc' ,
				'images/LoadingScreens/instruction_band_drums_animation%d.img.ngc' ,
				'images/LoadingScreens/instruction_band_vocals_animation%d.img.ngc'
			]
			x = [[151.5] , [371.5] , [531.5]]
			y = [[294.3] , [284.345] , [309.856]]
			w = [[60.5] , [60.5] , [60.5]]
			h = [[75.285995] , [75.285995] , [75.285995]]
			heap = <heap>
		}
	elseif ($game_mode = p4_pro_faceoff)
		PreDisplayLoadingScreen {
			num_anim_frames = 4
			anim_paths = ['images/LoadingScreens/loading_online_animation%d.img.ngc']
			x = [[284]]
			y = [[70]]
			w = [[69.6]]
			h = [[87]]
			heap = <heap>
		}
	else
		PreDisplayLoadingScreen {
			num_anim_frames = 8
			anim_paths = ['images/LoadingScreens/loading_animation%d.img.ngc']
			x = [[25.7]]
			y = [[64.4]]
			w = [[260]]
			h = [[364]]
			heap = <heap>
		}
	endif
endscript
