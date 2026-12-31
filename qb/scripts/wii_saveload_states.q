wii_memcard_save_error_boot_fs = {
	create_params = {
		header = qs("ERROR")
		message = save_failed
		option1_text = qs("Retry")
		option1_script = ui_wii_trc_handle_action
		option1_params = {
			action = save
			check_for_space = 1
			boot = 1
		}
		option2_text = qs(0x8ccc6e9a)
		option2_script = ui_wii_trc_handle_action
		option2_params = {
			action = disable_autosave
		}
	}
}
wii_memcard_corrupt_boot_fs = {
	create_params = {
		header = qs("ERROR")
		message = corrupt_boot
		option1_text = qs(0x21f73b70)
		option1_script = ui_wii_trc_handle_action
		option1_params = {
			action = delete_all_file
		}
		option2_text = qs(0xea6b87ed)
		option2_script = ui_wii_trc_handle_action
		option2_params = {
			action = wii_menu
		}
	}
}
wii_memcard_insufficient_space_boot_fs = {
	create_params = {
		header = qs("ERROR")
		message = insufficient_space
		option1_text = qs(0x8ccc6e9a)
		option1_script = ui_wii_trc_handle_action
		option1_params = {
			action = disable_autosave
			boot = 1
		}
		option2_text = qs(0xea6b87ed)
		option2_script = ui_wii_trc_handle_action
		option2_params = {
			action = wii_menu
		}
	}
}
wii_memcard_insufficient_inode_boot_fs = {
	create_params = {
		header = qs("ERROR")
		message = insufficient_inode
		option1_text = qs(0x8ccc6e9a)
		option1_script = ui_wii_trc_handle_action
		option1_params = {
			action = disable_autosave
			boot = 1
		}
		option2_text = qs(0xea6b87ed)
		option2_script = ui_wii_trc_handle_action
		option2_params = {
			action = wii_menu
		}
	}
}
wii_memcard_autosave_boot_fs = {
	create_params = {
		header = qs(0xb3d16ef9)
		message = disable_autosave
	}
}
wii_memcard_save_complete_boot_fs = {
	create_params = {
		header = qs("SUCCESSFUL")
		message = save_successful
	}
}
wii_memcard_save_error_ingame_fs = {
	create_params = {
		header = qs("ERROR")
		message = save_failed
		option1_text = qs("Retry")
		option1_script = ui_wii_trc_handle_action
		option1_params = {
			action = save
			check_for_space = 1
			boot = 0
		}
		option2_text = qs("Continue")
		option2_script = ui_wii_trc_handle_action
		option2_params = {
			action = leave_saveload_flow
		}
	}
}
wii_memcard_insufficient_space_ingame_fs = {
	create_params = {
		header = qs("ERROR")
		message = insufficient_space
		option1_text = qs(0x8ccc6e9a)
		option1_script = ui_wii_trc_handle_action
		option1_params = {
			action = leave_saveload_flow
		}
		option2_text = qs(0xea6b87ed)
		option2_script = ui_wii_trc_handle_action
		option2_params = {
			action = wii_menu
		}
	}
}
wii_memcard_corrupt_ingame_fs = {
	create_params = {
		header = qs("ERROR")
		message = corrupt_boot
		option1_text = qs(0x8ccc6e9a)
		option1_script = ui_wii_trc_handle_action
		option1_params = {
			action = leave_saveload_flow
		}
		option2_text = qs(0x21f73b70)
		option2_script = ui_wii_trc_handle_action
		option2_params = {
			action = delete_file
			ingame = 1
		}
	}
}
wii_memcard_insufficient_inode_ingame_fs = {
	create_params = {
		header = qs("ERROR")
		message = insufficient_inode
		option1_text = qs(0x8ccc6e9a)
		option1_script = ui_wii_trc_handle_action
		option1_params = {
			action = leave_saveload_flow
		}
		option2_text = qs(0xea6b87ed)
		option2_script = ui_wii_trc_handle_action
		option2_params = {
			action = wii_menu
		}
	}
}
wii_memcard_insufficient_space_jam_fs = {
	create_params = {
		header = qs("ERROR")
		message = insufficient_space_jam
		option1_text = qs(0x8ccc6e9a)
		option1_script = ui_wii_trc_handle_action
		option1_params = {
			action = leave_saveload_flow
		}
		option2_text = qs(0xea6b87ed)
		option2_script = ui_wii_trc_handle_action
		option2_params = {
			action = wii_menu
		}
	}
}
wii_memcard_insufficient_inode_jam_fs = {
	create_params = {
		header = qs("ERROR")
		message = insufficient_inode_jam
		option1_text = qs(0x8ccc6e9a)
		option1_script = ui_wii_trc_handle_action
		option1_params = {
			action = leave_saveload_flow
		}
		option2_text = qs(0xea6b87ed)
		option2_script = ui_wii_trc_handle_action
		option2_params = {
			action = wii_menu
		}
	}
}
wii_memcard_no_save_ingame_fs = {
	create_params = {
		header = qs(0xaf217c7b)
		message = no_save_boot
		option1_text = qs("Yes")
		option1_script = ui_wii_trc_handle_action
		option1_params = {
			action = save
			check_for_space = 1
			boot = 0
		}
		option2_text = qs("No")
		option2_script = ui_wii_trc_handle_action
		option2_params = {
			action = leave_saveload_flow
		}
	}
}
wii_memcard_overwrite_warning_ingame_fs = {
	create_params = {
		header = qs(0xb3d16ef9)
		message = overwrite_warning_ingame
		option1_text = qs("No")
		option1_script = ui_wii_trc_handle_action
		option1_params = {
			action = leave_saveload_flow
		}
		option2_text = qs("Yes")
		option2_script = ui_wii_trc_handle_action
		option2_params = {
			action = save
			check_for_space = 1
			boot = 0
		}
	}
}
wii_memcard_save_complete_ingame_fs = {
	create_params = {
		header = qs("SUCCESSFUL")
		message = save_successful
	}
}
wii_memcard_load_lose_progress_ingame_fs = {
	create_params = {
		header = qs(0xb3d16ef9)
		message = lose_progress_ingame
		option1_text = qs("Cancel")
		option1_script = ui_wii_trc_handle_action
		option1_params = {
			action = leave_saveload_flow
		}
		option2_text = qs("Continue")
		option2_script = ui_wii_trc_handle_action
		option2_params = {
			action = load
			boot = 0
		}
	}
}
wii_memcard_load_no_save_ingame_fs = {
	create_params = {
		header = qs("ERROR")
		message = no_save_ingame
		option1_text = qs("Continue")
		option1_script = ui_wii_trc_handle_action
		option1_params = {
			action = leave_saveload_flow
		}
		option2_text = qs("Retry")
		option2_script = ui_wii_trc_handle_action
		option2_params = {
			action = load
			boot = 0
		}
	}
}
wii_memcard_load_corrupt_ingame_fs = {
	create_params = {
		header = qs("ERROR")
		message = corrupt_boot
		option1_text = qs(0x8ccc6e9a)
		option1_script = ui_wii_trc_handle_action
		option1_params = {
			action = disable_autosave
		}
		option2_text = qs(0x21f73b70)
		option2_script = ui_wii_trc_handle_action
		option2_params = {
			action = delete_file
		}
	}
}
wii_memcard_load_complete_ingame_fs = {
	create_params = {
		header = qs("SUCCESSFUL")
		message = load_successful
	}
}
wii_memcard_insufficient_space_boot_wfc_only_fs = {
	create_params = {
		header = qs("ERROR")
		message = insufficient_space_wfc_only
		option1_text = qs("Continue")
		option1_script = ui_wii_trc_handle_action
		option1_params = {
			action = continue_to_menu
			boot = 1
			no_space_wfc = 1
		}
		option2_text = qs(0xea6b87ed)
		option2_script = ui_wii_trc_handle_action
		option2_params = {
			action = wii_menu
		}
	}
}
wii_memcard_insufficient_inode_boot_wfc_only_fs = {
	create_params = {
		header = qs("ERROR")
		message = insufficient_inode_wfc_only
		option1_text = qs("Continue")
		option1_script = ui_wii_trc_handle_action
		option1_params = {
			action = continue_to_menu
			boot = 1
			no_space_wfc = 1
		}
		option2_text = qs(0xea6b87ed)
		option2_script = ui_wii_trc_handle_action
		option2_params = {
			action = wii_menu
		}
	}
}
wii_mii_lib_corrupt = {
	create_params = {
		header = qs("ERROR")
		message = mii_channel_corrupt
		option1_text = qs("Back")
		option1_script = ui_wii_trc_handle_action
		option1_params = {
			action = generic_back
		}
	}
}
