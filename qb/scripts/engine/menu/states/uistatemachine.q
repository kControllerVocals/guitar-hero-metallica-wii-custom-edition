ui_task_menu_default_focus_id = current_menu
ui_task_menu_default_anim_in_script = task_menu_default_anim_in
ui_task_menu_default_anim_out_script = task_menu_default_anim_out
g_ui_event_mini_loading_screen = {
	enable = true
	active = false
	skip_next = false
}
g_ui_event_use_mini_loading_screen = true

script ui_state_enable_enable_mini_loading_screen 
	if GotParam \{true}
		change \{structurename = g_ui_event_mini_loading_screen
			enable = true}
	elseif GotParam \{false}
		if is_mini_loading_screen_visible
			hide_mini_loading_screen
		endif
		change \{structurename = g_ui_event_mini_loading_screen
			enable = false}
	else
		debug_ScriptAssert \{qs(0x76a9f1b5)}
	endif
endscript

script UI_InitializeStateMachine 
	if ObjectExists \{id = ui}
		return
	endif
	<com_disabled> = 0
	if NOT IsCompositeObjectManagerEnabled
		<com_disabled> = 1
		CompositeObjectManagerSetEnable \{on}
	endif
	CreateCompositeObject \{params = {
			name = ui
			permanent
		}
		Components = [
			{
				Component = EventCache
			}
			{
				Component = StateMachineManager
			}
			{
				Component = MenuStack
			}
		]
		heap = FrontEnd}
	if (<com_disabled> = 1)
		CompositeObjectManagerSetEnable \{off}
	endif
	RegisterUIStates
	MemPushContext \{heap_ui_pak_slot}
	CreatePakManMap \{map = ui_paks
		links = UIPaks
		folder = 'Pak/ui/'}
	MemPopContext
	ui :Fsm_Set \{state = UIstate_Null
		replacement = this
		params = {
			base_name = 'null'
		}}
endscript

script ui_print_states 
	ui :UnPause
	ui :FSM_PrintStateMachine
	ui :MenuStack_PrintContents
endscript

script Is_ui_event_running 
	if ScriptIsRunning \{ui_event_block}
		return \{true}
	endif
	return \{false}
endscript

script ui_event_if_camera_finished 
	if is_menu_camera_finished
		ui_event <...>
	endif
endscript

script ui_event \{force_event = false}
	if NOT ((<event> = menu_anim_in_done) || (<event> = menu_anim_out_done) || (<event> = menu_add_data) || (<event> = menu_remove_data))
		if (<force_event> = false)
			if Is_ui_event_running
				return
			endif
		endif
		spawnscriptnow ui_event_block params = <...>
	else
		ui_event_spawned <...>
	endif
endscript

script ui_event_spawned \{event = menu_change
		data = {
		}}
	if StructureContains \{Structure = data
			name = state}
		debug_Printf qs("\Lui_event event=%e state=%s") e = <event> s = (<data>.state) channel = ui_event
	else
		debug_Printf qs("\Lui_event event=%e") e = <event> channel = ui_event
	endif
	if GotParam \{mini_loading_screen_skip_next}
		change \{structurename = g_ui_event_mini_loading_screen
			skip_next = true}
	else
		<check_state> = UIstate_Null
		if GotParam \{state}
			<check_state> = <state>
		endif
		if StructureContains \{Structure = data
				name = state}
			<check_state> = (<data>.state)
		endif
		switch <check_state>
			case UIstate_boot_iis
			case uistate_signin
			case uistate_mainmenu_intro
			case uistate_gameplay
			case UIstate_pausemenu
			case uistate_song_unpause
			change \{structurename = g_ui_event_mini_loading_screen
				skip_next = true}
		endswitch
	endif
	ui :UnPause
	ui :EventCache_Add event_id = <event> event_data = <data>
endscript

script ui_event_add_params 
	ui_event event = menu_add_data data = <...>
endscript

script ui_event_remove_params 
	ui_event event = menu_remove_data data = <...>
endscript

script ui_event_add_continue \{event = menu_change}
	ui_event event = menu_add data = <add_state_data>
	begin
	if NOT Is_ui_event_running
		break
	endif
	Wait \{1
		gameframe}
	repeat
	ui_event event = <event> data = <continue_state_data>
	begin
	if NOT Is_ui_event_running
		break
	endif
	Wait \{1
		gameframe}
	repeat
endscript

script ui_event_block \{event = menu_change
		data = {
		}}
	if GotParam \{state}
		data = {<data> state = <state>}
	endif
	ui_event_spawned event = <event> data = <data>
	Block \{type = TaskMenu_Callback}
endscript

script ui_event_wait \{event = menu_change
		data = {
		}}
	spawnscriptnow ui_event_wait_spawned params = {<...>}
endscript

script ui_event_wait_spawned 
	ui_event_wait_for_safe
	if GotParam \{state}
		data = {<data> state = <state>}
	endif
	spawnscriptnow ui_event_block params = <...>
endscript

script ui_event_wait_for_safe 
	Wait \{1
		gameframe}
	begin
	if NOT Is_ui_event_running
		break
	endif
	Wait \{1
		gameframe}
	repeat
endscript

script ui_event_exists_in_stack 
	RequireParams \{[
			name
		]
		all}
	ui :MenuStack_GetStackContents
	if (<stack_size> < 1)
		return \{false}
	endif
	i = 0
	begin
	if ((<stack> [<i>].base_name) = <name>)
		return \{true}
	endif
	if GotParam \{above}
		if ((<stack> [<i>].base_name) = <above>)
			return \{false}
		endif
	endif
	i = (<i> + 1)
	repeat <stack_size>
	return \{false}
endscript

script ui_event_get_stack 
	ui :MenuStack_GetStackContents
	return {<...>}
endscript

script ui_state_pak_load 
	printf channel = TaskMenu 'UI: Loading pak "%s"' s = <pakname>
	SetPakManCurrent map = ui_paks pakname = <pakname>
endscript

script ui_state_anim_in_done 
	if ($g_ui_event_mini_loading_screen.active = true)
		change \{structurename = g_ui_event_mini_loading_screen
			active = false}
		printf \{'ui_event: pop_mini_loading_screen'}
		printstruct <...>
		pop_mini_loading_screen
	endif
	ui_event \{event = menu_anim_in_done}
endscript

script ui_state_anim_out_done 
	hide_glitch
	if ($g_ui_event_mini_loading_screen.enable = true)
		if ($g_ui_event_mini_loading_screen.active = false)
			if ($g_ui_event_mini_loading_screen.skip_next = true)
				change \{structurename = g_ui_event_mini_loading_screen
					skip_next = false}
			else
				change \{structurename = g_ui_event_mini_loading_screen
					active = true}
				printf \{'ui_event: push_mini_loading_screen'}
				printstruct <...>
				push_mini_loading_screen
			endif
		endif
	endif
	ui_event \{event = menu_anim_out_done}
endscript

script ui_event_get_top 
	ui_event_get_stack
	GetArraySize <stack>
	if (<array_size> > 0)
		return (<stack> [0])
	endif
endscript
