
script ui_create_cag_custom_body 
	part = (<instrument_info>.body_part)
	make_generic_menu \{vmenu_id = create_cag_custom_body_vmenu
		title = qs("Body")
		show_history}
	setup_cas_menu_handlers \{vmenu_id = create_cag_custom_body_vmenu
		camera_list = [
			'cag_custom_body'
			'cag_custom_body_R'
			'cag_custom_body_B'
			'cag_custom_body_L'
		]
		zoom_camera = 'cag_custom_body_zoom'}
	add_generic_menu_text_item {
		text = qs("STYLE")
		pad_choose_script = continue_to_type
		pad_choose_params = {
			part = <part>
			is_popup
			cam_name = 'cag_custom_body'
			camera_list = ['cag_custom_body' 'cag_custom_body_R' 'cag_custom_body_B' 'cag_custom_body_L']
			zoom_camera = 'cag_custom_body_zoom'
			is_esp = <is_esp>
		}
	}
	if GetCASAppearancePart part = <part>
		GetActualCASOptionStruct part = <part> desc_id = <desc_id>
		if GotParam \{Finishable}
			add_generic_menu_text_item {
				text = qs("Finishes")
				choose_state = UIstate_cag_select_part_inclusion
				choose_state_data = {part = (<Finishable>) body_part = <part> text = qs("Finishes") cam_name = 'cag_custom_body' container_id = <container_id> is_popup hist_tex = icon_cag_finishes camera_list = ['cag_custom_body' 'cag_custom_body_R' 'cag_custom_body_B' 'cag_custom_body_L'] zoom_camera = 'cag_custom_body_zoom'}
			}
		endif
		if GotParam \{Detailable}
			add_generic_menu_text_item {
				text = qs("Details")
				choose_state = UIstate_cag_select_part_inclusion
				choose_state_data = {part = (<Detailable>) body_part = <part> text = qs("Details") cam_name = 'cag_custom_body' container_id = <container_id> is_popup hist_tex = icon_details camera_list = ['cag_custom_body' 'cag_custom_body_R' 'cag_custom_body_B' 'cag_custom_body_L'] zoom_camera = 'cag_custom_body_zoom'}
			}
		endif
		if GotParam \{Logoable}
			add_generic_menu_text_item {
				text = qs("Band Logo")
				choose_state = UIstate_cag_select_part_inclusion
				choose_state_data = {part = (<Logoable>) body_part = <part> text = qs("Band Logo") cam_name = 'cag_custom_body' container_id = <container_id> is_popup hist_tex = icon_graphics camera_list = ['cag_custom_body' 'cag_custom_body_R' 'cag_custom_body_B' 'cag_custom_body_L'] zoom_camera = 'cag_custom_body_zoom'}
			}
		endif
	endif
	change \{generic_menu_block_input = 0}
	menu_finish \{car_helper_text}
	LaunchEvent type = focus target = create_cag_custom_body_vmenu data = {child_index = <selected_index>}
endscript

script ui_destroy_cag_custom_body 
	destroy_generic_menu
endscript

script ui_return_cag_custom_body 
	change \{generic_menu_block_input = 1}
	spawnscriptnow \{ui_event_block
		params = {
			event = menu_refresh
		}}
endscript

script continue_to_finishes 
	if Is_ui_event_running
		return \{false}
	endif
	ui_event_block event = menu_change data = {state = UIstate_cap_artist_layer_popout <...>}
endscript

script continue_to_type 
	if Is_ui_event_running
		return \{false}
	endif
	ui_event_block event = menu_change data = {state = UIstate_cag_custom_body_types <...>}
endscript
