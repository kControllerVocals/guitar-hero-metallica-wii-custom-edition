cache_build_band_members = 0
nondrummer_anim_node_ids = [
	Body
	BodyTimer
	moment_blend
	moment_branch
	momenttimer
	StrumTimer
	FretTimer
	FingerTimer
	FacialTimer
	Ik
	LeftHandPartial
	LeftArm
	LeftHand
	RightArm
	Face
	strum_anim_mod
	fret_anim_mod
	chord_anim_mod
	MaleAnimAdjust
	MaleAnimAdjust_Moment
	TweakBonesNode
	MirrorNode
	FemaleDiff
	vocal_face_mod
	Heel
]
drummer_anim_node_ids = [
	Body
	BodyTimer
	FacialTimer
	Ik
	LeftHandPartial
	LeftArm
	LeftHand
	RightArm
	Face
	FemaleDiff
	DrumKit
	moment_branch
	moment_blend
	moment_timer
	faceoff_blend
	faceoff_branch
	faceoff_timer
	TweakBonesNode
	MirrorNode
	Heel
]
guitarist_appearance = {
}
bassist_appearance = {
}
vocalist_appearance = {
}
drummer_appearance = {
}

script create_band_member \{name = Guitarist
		lightgroup = Band
		async = 0
		pos = (0.0, 0.0, 0.0)
		dir = (0.0, 0.0, 1.0)}
	RemoveParameter \{profile_struct}
	ps2_get_musician_context_data name = <name>
	create_band_member_wait_for_lock
	printf qs("\LCreate_Band_Member name=%a.............") a = <name>
	pos = (0.0, 0.0, 0.0)
	dir = (0.0, 0.0, 1.0)
	if GotParam \{start_node}
		if DoesWayPointExist name = <start_node>
			GetWaypointPos name = <start_node>
			GetWaypointDir name = <start_node>
		endif
	endif
	if CompositeObjectExists <name>
		ScriptAssert '%s already exists' s = <name>
	endif
	if NOT GotParam \{no_appearance_pak_load}
		UnloadAppearancePaks appearance = ($<bandmember_appearance>) asset_context = <asset_heap> async = <async>
		change globalname = <bandmember_appearance> newvalue = {}
	endif
	if NOT GotParam \{asset_heap}
		asset_heap = heap_musician_anim
	endif
	anim_asset_context = <asset_heap>
	if get_key_from_appearance key = anim_struct appearance = (<profile>.appearance)
		if GotParam \{loading_into_song}
			get_anim_struct_member anim_struct = <anim_struct> loading_into_song = <loading_into_song> member = <instrument>
		else
		endif
		if NOT StructureContains Structure = ($<anim_struct>) anim_asset_context
			ScriptAssert \{'anim_asset_context missing!'}
		endif
		anim_asset_context = (($<anim_struct>).anim_asset_context)
	else
		ScriptAssert \{'anim_struct not found in appearance'}
	endif
	RemoveParameter \{highway_texture}
	if GotParam \{loading_into_song}
		if GotParam \{player_status}
			if NOT (($<player_status>.part) = Vocals)
				if NOT get_highway_struct_from_appearance part = ($<player_status>.part) appearance = (<profile>.appearance)
					ScriptAssert \{'Problem grabbing highway struct'}
				endif
				if (($is_attract_mode = 1) || ((<profile>.name) = EmptyGuy))
					highway_pak = highway_axel
					highway_texture = highway_axel
				endif
				if ($Cheat_BlackHighway = 1)
					highway_pak = highway_black
					highway_texture = highway_black
				endif
				mpm_object_load_pak pak = <highway_pak> owner = <name> async = <async>
			endif
		else
			if ((<profile>.name) = Jimi)
				if (<name> = vocalist)
					if NOT get_highway_struct_from_appearance part = <instrument> appearance = (<profile>.appearance)
						ScriptAssert \{'Problem grabbing highway struct'}
					endif
					mpm_object_unload_paks owner = Guitarist async = <async>
					mpm_object_load_pak pak = <highway_pak> owner = <name> async = <async>
					get_band_member_player_status \{part = guitar}
					if GotParam \{band_member_player_status}
						change structurename = <band_member_player_status> highway_texture = <highway_texture>
						change structurename = <band_member_player_status> band_member = vocalist
					endif
					RemoveParameter \{highway_texture}
				endif
			endif
			if ((<profile>.name) = travis)
				if (<name> = Drummer)
					if NOT get_highway_struct_from_appearance part = <instrument> appearance = (<profile>.appearance)
						ScriptAssert \{'Problem grabbing highway struct'}
					endif
					mpm_object_unload_paks owner = Drummer async = <async>
					mpm_object_load_pak pak = <highway_pak> owner = <name> async = <async>
					get_band_member_player_status \{part = drum}
					if GotParam \{band_member_player_status}
						change structurename = <band_member_player_status> highway_texture = <highway_texture>
						change structurename = <band_member_player_status> band_member = Drummer
					endif
					RemoveParameter \{highway_texture}
				endif
			endif
		endif
	endif
	GetPakManCurrent \{map = zones}
	switch <pak>
		case z_viewer
		lightgroup = none
		default
		switch <name>
			case Drummer
			case drummer2
			lightgroup = [Band Drummer]
			case bassist
			lightgroup = [Band Alt_Band bassist]
			case Guitarist
			case guitarist2
			lightgroup = [Band Alt_Band Guitarist]
			case vocalist
			case vocalist2
			lightgroup = [Band Alt_Band vocalist]
			default
			lightgroup = [Band Alt_Band]
		endswitch
	endswitch
	ik_params = Hero_Ik_params
	if GotParam \{player_status}
		if GotParam \{highway_texture}
			change structurename = <player_status> highway_texture = <highway_texture>
		endif
		change structurename = <player_status> band_member = <name>
	endif
	get_is_female_from_appearance appearance = (<profile>.appearance)
	switch (<instrument>)
		case drum
		if get_key_from_appearance key = drummer_skeleton appearance = (<profile>.appearance)
			FormatText TextName = skeleton_pak_name 'pak\\skeletons\\skeleton_%a.pak' a = <drummer_skeleton>
			FormatText checksumname = skeleton '%a' a = <drummer_skeleton>
		elseif (<is_female> = 1)
			FormatText TextName = skeleton_pak_name 'pak\\skeletons\\drummer_skeleton%af.pak' a = <asset_slot_num>
			FormatText checksumname = skeleton 'drummer_skeleton%af' a = <asset_slot_num>
		else
			FormatText TextName = skeleton_pak_name 'pak\\skeletons\\drummer_skeleton%am.pak' a = <asset_slot_num>
			FormatText checksumname = skeleton 'drummer_skeleton%am' a = <asset_slot_num>
		endif
		default
		if get_key_from_appearance key = rocker_skeleton appearance = (<profile>.appearance)
			FormatText TextName = skeleton_pak_name 'pak\\skeletons\\skeleton_%a.pak' a = <rocker_skeleton>
			FormatText checksumname = skeleton '%a' a = <rocker_skeleton>
		elseif (<is_female> = 1)
			FormatText TextName = skeleton_pak_name 'pak\\skeletons\\guitarist_skeleton%af.pak' a = <asset_slot_num>
			FormatText checksumname = skeleton 'guitarist_skeleton%af' a = <asset_slot_num>
		else
			FormatText TextName = skeleton_pak_name 'pak\\skeletons\\guitarist_skeleton%am.pak' a = <asset_slot_num>
			FormatText checksumname = skeleton 'guitarist_skeleton%am' a = <asset_slot_num>
		endif
	endswitch
	PushAssetContext context = <asset_heap>
	LoadPak <skeleton_pak_name> heap = <asset_heap>
	PopAssetContext
	if GotParam \{loading_into_song}
		maybe_use_song_or_venue_specific_instrument {song = $current_song venue = $current_level appearance = (<profile>.appearance) name = (<profile>.name)}
	else
		appearance = (<profile>.appearance)
	endif
	change globalname = <bandmember_appearance> newvalue = <appearance>
	temp_instrument = <instrument>
	if GotParam \{no_instrument_pak_load}
		temp_instrument = none
	endif
	if NOT GotParam \{no_appearance_pak_load}
		LoadAppearancePaks appearance = <appearance> heap = (<asset_heap>) instrument = <temp_instrument> asset_context = <asset_heap> async = <async>
	endif
	shadow_models = []
	get_key_from_appearance key = shadow_models appearance = (<profile>.appearance)
	CreateCompositeObject {
		Components = [
			{
				Component = skeleton
				SkeletonName = <skeleton>
				allow_reset
			}
			{
				Component = SetDisplayMatrix
			}
			{
				Component = AnimTree
				SkeletonName = <skeleton>
			}
			{
				Component = Model
				lightgroup = <lightgroup>
			}
			{
				Component = motion
			}
			{
				Component = ModelBuilder
			}
		]
		params = {
			<profile>
			pos = <pos>
			assetcontext = <asset_heap>
			object_type = bandmember
			profilebudget = 800
			name = <name>
		}
	}
	<name> :Obj_SetOrientation dir = <dir>
	get_body_checksum_from_appearance appearance = (<profile>.appearance)
	get_is_female_from_appearance appearance = (<profile>.appearance)
	if NOT (GotParam is_female)
		is_female = 0
	endif
	<name> :SetTags asset_heap = <asset_heap>
	<name> :SetTags body_checksum = <body_checksum>
	<name> :SetTags is_female = <is_female>
	if GotParam \{anim_struct_member}
		<name> :SetTags anim_struct = (<anim_struct_member>.anim_set)
	endif
	GenerateChecksumFromStruct struct = (<profile>.appearance)
	<name> :SetTags appearance_checksum = <structure_checksum>
	<name> :SetTags geom_heap = <asset_heap>
	<name> :SetTags current_instrument = <temp_instrument>
	switch <name>
		case cas_musician1
		case cas_musician2
		case cas_musician3
		case cas_musician4
		default
		switch (<instrument>)
			case Vocals
			desired_tree = vocalist_static_tree
			case drum
			desired_tree = drummer_static_tree
			default
			desired_tree = guitarist_static_tree
		endswitch
		if ((<profile>.name) = LarsUlrich)
			if (<desired_tree> = drummer_static_tree)
				desired_tree = drummer_Lars_static_tree
				ik_params = Drummer_Lars_IK_Params
			endif
		endif
	endswitch
	if is_current_band_metallica
		if ($current_song = EnterSandman && <instrument> = drum)
			<name> :cas_apply_bone_transforms bone_info = {bone = Bone_Pelvis translation = {value = (0.0, 0.025, 0.0)}}
			<name> :cas_apply_bone_transforms bone_info = {bone = Bone_IK_Foot_Slave_L translation = {value = (0.0, 0.025, 0.0)}}
			<name> :cas_apply_bone_transforms bone_info = {bone = Bone_IK_Foot_Slave_R translation = {value = (0.0, 0.025, 0.0)}}
		endif
	endif
	if (<instrument> = drum)
		node_ids = $drummer_anim_node_ids
	else
		node_ids = $nondrummer_anim_node_ids
	endif
	if ((<instrument> = guitar && <name> = Guitarist))
		ik_params = guitarist_IK_Params
	endif
	<name> :Anim_InitTree {
		Tree = $<desired_tree>
		NodeIdDeclaration = <node_ids>
		params = {
			ik_params = <ik_params>
		}
	}
	if (<instrument> = drum)
		if (<is_female> = 1)
			<name> :Anim_Command target = FemaleDiff command = Modulate_SetStrength params = {strength = 1.0}
		endif
	endif
	<name> :cas_reset_bones
	with_mic = 0
	if GotParam \{loading_into_song}
		get_song_struct song = <loading_into_song>
		if StructureContains Structure = <song_struct> parts_with_mic
			if ArrayContains array = (<song_struct>.parts_with_mic) contains = <name>
				with_mic = 1
			endif
		endif
	endif
	if (<name> = vocalist)
		if (<instrument> = guitar || <instrument> = Bass)
			with_mic = 1
		endif
	endif
	ExtendCRC <name> '_Info' out = info_struct
	change structurename = <info_struct> part = <instrument>
	change structurename = <info_struct> playing = true
	if (<with_mic> = 1)
		LoadPartPak appearance = (<profile>.appearance) part = CAS_Mic_Stand heap = (<asset_heap>) instrument = Vocals asset_context = <asset_heap> async = 0
		LoadPartPak appearance = (<profile>.appearance) part = CAS_Mic heap = (<asset_heap>) instrument = Vocals asset_context = <asset_heap> async = 0
	endif
	if NOT <name> :build_band_member_from_appearance {
			name = (<profile>.name)
			appearance = (<profile>.appearance)
			lightgroup = <lightgroup>
			async = <async>
			instrument = <instrument>
			loading_into_song = <loading_into_song>
			with_mic = <with_mic>
			geom_heap = <asset_heap>
			assetcontext = <asset_heap>
		}
		cancelled = 1
	endif
	printf 'anim_asset_context context=%c' c = <anim_asset_context>
	create_band_member_unlock
	if GotParam \{cancelled}
		return \{false}
	endif
	return \{true}
endscript

script get_body_checksum_from_appearance 
	if StructureContains Structure = <appearance> CAS_Body
		return body_checksum = ((<appearance>.CAS_Body).desc_id)
	endif
	if StructureContains Structure = <appearance> CAS_Full_Body
		return body_checksum = ((<appearance>.CAS_Full_Body).desc_id)
	endif
	printstruct <appearance>
	ScriptAssert \{'Character has no body!'}
endscript

script get_is_female_from_appearance 
	if StructureContains Structure = <appearance> CAS_Body
		GetActualCASOptionStruct part = CAS_Body desc_id = ((<appearance>.CAS_Body).desc_id)
	endif
	if StructureContains Structure = <appearance> CAS_Full_Body
		GetActualCASOptionStruct part = CAS_Full_Body desc_id = ((<appearance>.CAS_Full_Body).desc_id)
	endif
	if NOT GotParam \{is_female}
		ScriptAssert \{'Character has no body!'}
		<is_female> = 0
	endif
	return is_female = <is_female>
endscript

script build_band_member_from_appearance \{instrument = none
		with_mic = 0}
	if GotParam \{loading_into_song}
		maybe_use_song_or_venue_specific_instrument {song = $current_song venue = $current_level appearance = <appearance> name = <name>}
	endif
	if (<with_mic> = 1)
		if (<instrument> = guitar)
			instrument = Guitar_And_Vocals
		elseif (<instrument> = Bass)
			instrument = Bass_And_Vocals
		elseif (<instrument> = Vocals)
			instrument = Guitar_And_Vocals
		endif
	endif
	get_hat_hair_choice appearance = <appearance>
	buildscriptparams = {
		lightgroup = <lightgroup>
		temporary_heap = heap_cas
		instrument = <instrument>
		hat_hair_choice = <hat_hair_choice>
	}
	ModelBuilder_Preload {
		<...>
		geom_heap = <geom_heap>
		assetcontext = <assetcontext>
		appearance = <appearance>
		buildscriptparams = <buildscriptparams>
	}
	if NOT GotParam \{cancelled}
		Obj_GetID
		if (<with_mic> = 1 && <ObjID> != vocalist)
			if NOT (<instrument> = Vocals)
			endif
		endif
		return \{true}
	endif
	return \{false}
endscript

script get_anim_struct_member 
	if NOT ($current_song = jamsession)
		if GotParam \{loading_into_song}
			get_song_prefix song = <loading_into_song>
			ExtendCRC <anim_struct> '_' out = song_anim_struct
			ExtendCRC <song_anim_struct> <song_prefix> out = song_anim_struct
			if GlobalExists name = <song_anim_struct> type = Structure
				if use_alternate_anim_struct song = <loading_into_song>
					AppendSuffixToChecksum Base = <song_anim_struct> SuffixString = '_alt'
					if GlobalExists name = <appended_id> type = Structure
						song_anim_struct = <appended_id>
					endif
				endif
				if StructureContains Structure = ($<song_anim_struct>) <member>
					printf 'get_anim_struct_member - Using song anim struct : %s' s = <song_anim_struct> DoNotResolve
					printstruct <...>
					return true anim_struct_member = (($<song_anim_struct>).<member>)
				elseif (<member> = Bass || <member> = rhythm)
					printf \{'get_anim_struct_member - Dropping from bass to guitar struct'}
					if StructureContains Structure = ($<song_anim_struct>) guitar
						printf 'get_anim_struct_member - Using song anim struct : %s' s = <song_anim_struct> DoNotResolve
						return true anim_struct_member = (($<song_anim_struct>).guitar)
					endif
				endif
			endif
		endif
	endif
	if GlobalExists name = <anim_struct> type = Structure
		if NOT ($guitar_character_loops_state = loop_paks_enabled)
			AppendSuffixToChecksum Base = <anim_struct> SuffixString = '_alt'
			if GlobalExists name = <appended_id> type = Structure
				anim_struct = <appended_id>
			endif
		endif
		if StructureContains Structure = ($<anim_struct>) <member>
			printf 'get_anim_struct_member - Using global anim struct : %s' s = <anim_struct> DoNotResolve
			printstruct <...>
			return true anim_struct_member = (($<anim_struct>).<member>)
		elseif (<member> = Bass || <member> = rhythm)
			printf \{'get_anim_struct_member - Dropping from bass to guitar struct'}
			if StructureContains Structure = ($<anim_struct>) guitar
				printf 'get_anim_struct_member - Using global anim struct : %s' s = <anim_struct> DoNotResolve
				return true anim_struct_member = (($<anim_struct>).guitar)
			endif
		endif
	endif
	printf 'get_anim_struct_member - Failed! : %s' s = <anim_struct> DoNotResolve
	printstruct <...>
	return \{false}
endscript

script preload_band_member \{name = Guitarist
		async = 0}
	create_band_member_wait_for_lock
	filename_crc = none
	instrument_crc = none
	create_band_member_unlock
	return filename_crc = <filename_crc> instrument_crc = <instrument_crc> true
endscript

script preload_band_member_finish \{name = Guitarist
		async = 0}
	create_band_member_wait_for_lock
	create_band_member_unlock
endscript
create_band_member_lock_queue = 0
create_band_member_lock = 0

script create_band_member_unlock 
	change \{create_band_member_lock = 0}
endscript

script create_band_member_wait_for_lock 
	begin
	if ($create_band_member_lock_queue = 0)
		break
	endif
	WaitOneGameFrame
	repeat
	change \{create_band_member_lock_queue = 1}
	begin
	if ($create_band_member_lock = 0)
		break
	endif
	WaitOneGameFrame
	repeat
	change \{create_band_member_lock_queue = 0}
	change \{create_band_member_lock = 1}
endscript

script destroy_band 
	if ($in_tutorial_mode = 1)
		ScriptAssert \{'should not destroy band in tutorial mode'}
	endif
	cas_destroy_all_characters
	band_stop_anims
	destroy_band_member \{name = Guitarist}
	destroy_band_member \{name = guitarist2}
	destroy_band_member \{name = bassist}
	destroy_band_member \{name = bassist2}
	destroy_band_member \{name = Drummer}
	destroy_band_member \{name = drummer2}
	destroy_band_member \{name = vocalist}
	destroy_band_member \{name = vocalist2}
	band_unload_anim_paks
	if GotParam \{unload_paks}
		mpm_flush_all_paks
	endif
endscript

script destroy_band_member 
	ps2_get_musician_context_data name = <name>
	if CompositeObjectExists name = <name>
		<name> :Obj_ResetBones
		BandManager_RemoveCharacter name = <name>
		<name> :Die
		FlushDeadObjects
		mpm_object_unload_paks owner = <name>
		FlushDeadObjects
		if get_key_from_appearance key = drummer_skeleton appearance = ($<bandmember_appearance>)
			FormatText TextName = skeleton_pak_name 'pak\\skeletons\\skeleton_%a.pak' a = <drummer_skeleton>
			PushAssetContext context = <asset_heap>
			UnloadPak <skeleton_pak_name> heap = <asset_heap> SameHeaps
			PopAssetContext
		elseif get_key_from_appearance key = rocker_skeleton appearance = ($<bandmember_appearance>)
			FormatText TextName = skeleton_pak_name 'pak\\skeletons\\skeleton_%a.pak' a = <rocker_skeleton>
			PushAssetContext context = <asset_heap>
			UnloadPak <skeleton_pak_name> heap = <asset_heap> SameHeaps
			PopAssetContext
		else
			get_is_female_from_appearance appearance = ($<bandmember_appearance>)
			if (<is_female> = 1)
				FormatText TextName = skeleton_pak_name 'pak\\skeletons\\drummer_skeleton%af.pak' a = <asset_slot_num>
				if IsPakLoaded <skeleton_pak_name> heap = <asset_heap>
					PushAssetContext context = <asset_heap>
					UnloadPak <skeleton_pak_name> heap = <asset_heap> SameHeaps
					PopAssetContext
				else
					FormatText TextName = skeleton_pak_name 'pak\\skeletons\\guitarist_skeleton%af.pak' a = <asset_slot_num>
					PushAssetContext context = <asset_heap>
					UnloadPak <skeleton_pak_name> heap = <asset_heap> SameHeaps
					PopAssetContext
				endif
			else
				FormatText TextName = skeleton_pak_name 'pak\\skeletons\\drummer_skeleton%am.pak' a = <asset_slot_num>
				if IsPakLoaded <skeleton_pak_name> heap = <asset_heap>
					PushAssetContext context = <asset_heap>
					UnloadPak <skeleton_pak_name> heap = <asset_heap> SameHeaps
					PopAssetContext
				else
					FormatText TextName = skeleton_pak_name 'pak\\skeletons\\guitarist_skeleton%am.pak' a = <asset_slot_num>
					PushAssetContext context = <asset_heap>
					UnloadPak <skeleton_pak_name> heap = <asset_heap> SameHeaps
					PopAssetContext
				endif
			endif
		endif
		if NOT GotParam \{no_appearance_pak_unload}
			UnloadAppearancePaks appearance = ($<bandmember_appearance>) no_wait asset_context = <asset_heap>
			change globalname = <bandmember_appearance> newvalue = {}
		endif
	endif
endscript

script kill_character_scripts 
	printf \{qs("\Lkill character scripts.......")}
	if CompositeObjectExists \{name = Guitarist}
		Guitarist :Obj_SwitchScript \{EmptyScript}
	endif
	if CompositeObjectExists \{name = bassist}
		bassist :Obj_SwitchScript \{EmptyScript}
	endif
	if CompositeObjectExists \{name = vocalist}
		vocalist :Obj_SwitchScript \{EmptyScript}
	endif
	if CompositeObjectExists \{name = Drummer}
		Drummer :Obj_SwitchScript \{EmptyScript}
	endif
endscript

script EmptyScript 
endscript

script hero_pause_anim 
	if Anim_AnimNodeExists \{id = BodyTimer}
		Anim_Command \{target = BodyTimer
			command = Timer_SetSpeed
			params = {
				Speed = 0.0
			}}
	endif
endscript

script hero_unpause_anim 
	if Anim_AnimNodeExists \{id = BodyTimer}
		Anim_Command \{target = BodyTimer
			command = Timer_SetSpeed
			params = {
				Speed = 1.0
			}}
	endif
endscript

script hero_enable_mirroring 
	if Anim_AnimNodeExists \{id = MirrorNode}
		Anim_Command \{target = MirrorNode
			command = Mirror_SetState
			params = {
				on
			}}
	endif
endscript

script hero_disable_mirroring 
	if Anim_AnimNodeExists \{id = MirrorNode}
		Anim_Command \{target = MirrorNode
			command = Mirror_SetState
			params = {
				off
			}}
	endif
endscript

script band_play_strum_anim 
	if CompositeObjectExists name = <name>
		<name> :hero_play_strum_anim Anim = <Anim>
	endif
endscript

script band_play_fret_anim 
	if CompositeObjectExists name = <name>
		<name> :hero_play_fret_anim Anim = <Anim>
	endif
endscript

script band_play_finger_anim 
	if CompositeObjectExists name = <name>
		<name> :hero_play_finger_anim Anim = <Anim>
	endif
endscript

script hero_play_facial_anim \{BlendDuration = 0.0}
	if Anim_AnimNodeExists \{id = Face}
		Obj_GetID
		if ((<ObjID> = vocalist) || (<ObjID> = vocalist2))
			Tree = $vocalist_face_branch
		else
			Tree = $hero_face_branch
		endif
		Anim_Command {
			target = Face
			command = DegenerateBlend_AddBranch
			params = {
				Tree = <Tree>
				BlendDuration = <BlendDuration>
				params = {
					facial_anim = <Anim>
				}
			}
		}
	endif
endscript

script hero_clear_facial_anim \{BlendDuration = 0.0}
	if Anim_AnimNodeExists \{id = Face}
		Anim_Command {
			target = Face
			command = DegenerateBlend_AddBranch
			params = {
				Tree = $hero_empty_branch
				BlendDuration = <BlendDuration>
			}
		}
	endif
endscript

script hero_add_clothing_difference_anim 
	if NOT GotParam \{Anim}
		return
	endif
	Anim_Command target = Heel command = ApplyHeelDifference_SetAnim params = {Anim = <Anim>}
endscript

script hero_wait_until_anim_finished \{Timer = BodyTimer}
	begin
	if hero_anim_complete Timer = <Timer>
		break
	endif
	WaitOneGameFrame
	repeat
endscript

script hero_wait_until_anim_near_end \{Timer = BodyTimer
		time_from_end = 0.2}
	begin
	if hero_anim_near_end Timer = <Timer> time_from_end = <time_from_end>
		break
	endif
	WaitOneGameFrame
	repeat
endscript

script hero_anim_near_end \{Timer = BodyTimer}
	if NOT Anim_AnimNodeExists id = <Timer>
		return \{true}
	else
		if Anim_Command target = <Timer> command = Timer_Wait params = {SecondsFromEnd = <time_from_end>}
			return \{true}
		else
			return \{false}
		endif
	endif
endscript

script hero_disable_arms \{blend_time = 0.0}
	Obj_GetID
	Band_SetIKChain name = <ObjID> chain = slave
	return
endscript

script hero_enable_arms \{blend_time = 0.0}
	Obj_GetID
	Band_SetIKChain name = <ObjID> chain = guitar
	return
endscript

script hero_toggle_arms \{num_arms = 2
		prev_num_arms = 0
		blend_time = 0.25}
	disable_left_arm = false
	enable_left_arm = false
	disable_right_arm = false
	enable_right_arm = false
	if (<num_arms> = 0)
		if (<prev_num_arms> = 1)
			disable_right_arm = true
		elseif (<prev_num_arms> = 2)
			disable_left_arm = true
			disable_right_arm = true
		endif
	elseif (<num_arms> = 1)
		if (<prev_num_arms> = 2)
			disable_right_arm = true
			enable_left_arm = true
		endif
	elseif (<num_arms> = 2)
		if (<prev_num_arms> = 0)
			enable_left_arm = true
			enable_right_arm = true
		elseif (<prev_num_arms> = 1)
			enable_right_arm = true
		endif
	endif
	if Anim_AnimNodeExists \{id = Ik}
		if Anim_Command \{target = Ik
				command = IK_HasChain
				params = {
					chain = Bone_IK_Hand_Slave_L
				}}
			left_hand_bone = Bone_IK_Hand_Slave_L
			right_hand_bone = Bone_IK_Hand_Slave_R
		elseif Anim_Command \{target = Ik
				command = IK_HasChain
				params = {
					chain = Bone_IK_Hand_Guitar_L
				}}
			left_hand_bone = Bone_IK_Hand_Guitar_L
			right_hand_bone = Bone_IK_Hand_Guitar_R
		else
			ScriptAssert \{'No valid IK chain to work with'}
		endif
	endif
	if (<disable_left_arm> = true)
		printf \{channel = newdebug
			qs("\Ldisable_left_arm is true ")}
		if Anim_AnimNodeExists \{id = Ik}
			Anim_Command {
				target = Ik
				command = IK_SetChainStrength
				params = {
					strength = 0.0
					BlendDuration = <blend_time>
					chain = <left_hand_bone>
				}
			}
		else
			printf \{channel = newdebug
				qs("\Lik node doesn't exist.......")}
		endif
	endif
	if (<disable_right_arm> = true)
		if Anim_AnimNodeExists \{id = Ik}
			Anim_Command {
				target = Ik
				command = IK_SetChainStrength
				params = {
					strength = 0.0
					BlendDuration = <blend_time>
					chain = <right_hand_bone>
				}
			}
		endif
	endif
	if (<enable_left_arm> = true)
		if Anim_AnimNodeExists \{id = Ik}
			Anim_Command {
				target = Ik
				command = IK_SetChainStrength
				params = {
					strength = 1.0
					BlendDuration = <blend_time>
					chain = <left_hand_bone>
				}
			}
		endif
	endif
	if (<enable_right_arm> = true)
		if Anim_AnimNodeExists \{id = Ik}
			Anim_Command {
				target = Ik
				command = IK_SetChainStrength
				params = {
					strength = 1.0
					BlendDuration = <blend_time>
					chain = <right_hand_bone>
				}
			}
		endif
	endif
endscript

script killanim 
	Skeleton_GetSkeletonName
	ExtendCRC <SkeletonName> '_default' out = Anim
	obj_killallspawnedscripts
	hero_play_anim Anim = <Anim> BlendDuration = 0.0
endscript

script handle_moment_anim_blending 
	Obj_GetID
	Anim_Command \{target = moment_blend
		command = PartialSwitch_SetState
		params = {
			on
			BlendDuration = 0.0
		}}
	Anim_Command \{target = BodyTimer
		command = Timer_Pause}
	stop_loop_cameras name = <ObjID>
	Anim_Command \{target = momenttimer
		command = Timer_WaitAnimComplete}
	Wait \{2
		gameframes}
	end_moment_anim
endscript

script end_moment_anim 
	Obj_GetID
	Obj_KillSpawnedScript \{name = handle_drummer_moment_anim_blending}
	if Anim_AnimNodeExists \{id = moment_blend}
		Anim_Command \{target = moment_blend
			command = PartialSwitch_SetState
			params = {
				off
				BlendDuration = 0.0
			}}
		Anim_Command \{target = moment_branch
			command = DegenerateBlend_AddBranch
			params = {
				Tree = $hero_empty_branch
				BlendDuration = 0.0
			}}
	endif
	if Anim_AnimNodeExists \{id = BodyTimer}
		Anim_Command \{target = BodyTimer
			command = Timer_Unpause}
	endif
	ExtendCRC <ObjID> '_Info' out = info_struct
	part = ($<info_struct>.part)
	GetPakManCurrent \{map = zones}
	if (<pak> != z_soundcheck && <pak> != z_objviewer)
		if (<part> = guitar || <part> = Bass || <part> = rhythm)
			chain = guitar
		else
			chain = slave
		endif
		Band_SetIKChain name = <ObjID> chain = <chain>
	endif
	start_loop_cameras name = <ObjID>
	if CompositeObjectExists \{name = Guitarist}
		Guitarist :Obj_SetBoundingSphere \{10}
	endif
	if CompositeObjectExists \{name = bassist}
		bassist :Obj_SetBoundingSphere \{10}
	endif
	if CompositeObjectExists \{name = vocalist}
		vocalist :Obj_SetBoundingSphere \{10}
	endif
	Wait \{1
		gameframe}
	GetPakManCurrent \{map = zones}
	if (<pak> != z_soundcheck && <pak> != z_objviewer)
		Band_MoveToStartNode name = <ObjID>
	endif
endscript

script stop_loop_cameras 
	if (<name> = Drummer)
		return
	endif
	ExtendCRC <name> '_mocap_lock_target_01' out = camera1
	if CompositeObjectExists name = <camera1>
		if <camera1> :Anim_AnimNodeExists id = BodyTimer
			<camera1> :Anim_Command target = BodyTimer command = Timer_Pause
		endif
	endif
	ExtendCRC <name> '_mocap_lock_target_02' out = camera2
	if CompositeObjectExists name = <camera2>
		if <camera2> :Anim_AnimNodeExists id = BodyTimer
			<camera2> :Anim_Command target = BodyTimer command = Timer_Pause
		endif
	endif
endscript

script start_loop_cameras 
	ExtendCRC <name> '_mocap_lock_target_01' out = camera1
	if CompositeObjectExists name = <camera1>
		if <camera1> :Anim_AnimNodeExists id = BodyTimer
			<camera1> :Anim_Command target = BodyTimer command = Timer_Unpause
		endif
	endif
	ExtendCRC <name> '_mocap_lock_target_02' out = camera2
	if CompositeObjectExists name = <camera2>
		if <camera2> :Anim_AnimNodeExists id = BodyTimer
			<camera2> :Anim_Command target = BodyTimer command = Timer_Unpause
		endif
	endif
endscript

script set_timer_node_speed 
endscript

script handle_drummer_moment_anim_blending 
	Anim_Command \{target = moment_blend
		command = PartialSwitch_SetState
		params = {
			on
			BlendDuration = 0.1
		}}
	Anim_Command \{target = moment_timer
		command = Timer_WaitAnimComplete}
	Anim_Command \{target = moment_blend
		command = PartialSwitch_SetState
		params = {
			off
			BlendDuration = 0.1
		}}
endscript

script end_drummer_moment_anim 
	Obj_KillSpawnedScript \{name = handle_drummer_moment_anim_blending}
	Anim_Command \{target = moment_blend
		command = PartialSwitch_SetState
		params = {
			off
			BlendDuration = 0.0
		}}
endscript

script drummer_faceoff_rest 
	Anim = Drum_HTH_Loop_NoTempo
	Anim_Command {
		target = faceoff_branch
		command = DegenerateBlend_AddBranch
		params = {
			Tree = $faceoff_drummer_notempo
			BlendDuration = 0.0
			params = {
				Anim = <Anim>
			}
		}
	}
	Anim_Command \{target = faceoff_blend
		command = PartialSwitch_SetState
		params = {
			on
			BlendDuration = 0.3
		}}
endscript

script drummer_faceoff_play 
	Anim_Command \{target = faceoff_blend
		command = PartialSwitch_SetState
		params = {
			off
			BlendDuration = 0.3
		}}
endscript
faceoff_drummer_notempo = {
	type = Cycle
	id = faceoff_timer
	Anim = Anim
	[
		{
			type = Source
			Anim = Anim
		}
	]
}

script hide_mic 
	SwitchOffAtomic \{CAS_Mic}
	SwitchOffAtomic \{CAS_Mic_Stand}
endscript

script show_mic 
	SwitchOnAtomic \{CAS_Mic}
	SwitchOnAtomic \{CAS_Mic_Stand}
endscript

script hide_mic_stand 
	SwitchOffAtomic \{CAS_Mic_Stand}
endscript

script show_mic_stand 
	SwitchOnAtomic \{CAS_Mic_Stand}
endscript

script hide_mic_microphone 
	SwitchOffAtomic \{CAS_Mic}
endscript

script show_mic_microphone 
	SwitchOnAtomic \{CAS_Mic}
endscript

script hide_Drumkit 
	SwitchOffAtomic \{CAS_Drums}
endscript

script show_Drumkit 
	SwitchOnAtomic \{CAS_Drums}
endscript

script vocalist_facial_animations_start \{Blendtime = 0.3}
	Anim_Command target = vocal_face_mod command = Modulate_StartBlend params = {Blendtime = <Blendtime> blendcurve = [1 0]}
endscript

script vocalist_facial_animations_stop \{Blendtime = 0.3}
	Anim_Command target = vocal_face_mod command = Modulate_StartBlend params = {Blendtime = <Blendtime> blendcurve = [0 1]}
endscript
generic_static_tree = {
	type = DegenerateBlend
	id = Body
}
guitarist_static_tree = {
	type = ApplyHeelDifference
	id = Heel
	[
		{
			type = Ik
			two_bone_chains = ik_params
			id = Ik
			[
				{
					type = TweakBones
					id = TweakBonesNode
					[
						{
							type = PartialSwitch
							state = on
							[
								{
									type = DegenerateBlend
									id = Face
								}
								{
									type = applydifference
									id = LeftHandPartial
									[
										{
											$hero_arm_branch
										}
										{
											type = PartialSwitch
											state = off
											id = moment_blend
											[
												{
													type = ApplyFemaleDifference
													id = MaleAnimAdjust_Moment
													Anim = GH_Rocker_Female_GuitarRaise_D
													[
														{
															type = DegenerateBlend
															id = moment_branch
														}
													]
												}
												{
													type = ApplyFemaleDifference
													id = MaleAnimAdjust
													Anim = GH_Rocker_Female_GuitarRaise_D
													[
														{
															type = DegenerateBlend
															id = Body
														}
													]
												}
											]
										}
									]
								}
							]
						}
					]
				}
			]
		}
	]
}
frontend_static_tree = {
	type = ApplyHeelDifference
	id = Heel
	[
		{
			type = Ik
			two_bone_chains = ik_params
			id = Ik
			[
				{
					type = ApplyFemaleDifference
					id = MaleAnimAdjust
					Anim = GH_Rocker_Female_GuitarRaise_D
					[
						{
							type = TweakBones
							id = TweakBonesNode
							[
								{
									type = PartialSwitch
									state = on
									[
										{
											type = DegenerateBlend
											id = Face
										}
										{
											type = applydifference
											id = LeftHandPartial
											[
												{
													$hero_arm_branch
												}
												{
													type = DegenerateBlend
													type = PartialSwitch
													state = off
													id = moment_blend
													[
														{
															type = DegenerateBlend
															id = moment_branch
														}
														{
															type = DegenerateBlend
															id = Body
														}
													]
												}
											]
										}
									]
								}
							]
						}
					]
				}
			]
		}
	]
}
hero_arm_branch = {
	type = Add
	[
		{
			type = Add
			[
				{
					type = modulate
					strength = 1.0
					id = fret_anim_mod
					[
						{
							type = DegenerateBlend
							id = LeftArm
						}
					]
				}
				{
					type = modulate
					strength = 1.0
					id = chord_anim_mod
					[
						{
							type = DegenerateBlend
							id = LeftHand
						}
					]
				}
			]
		}
		{
			type = modulate
			strength = 1.0
			id = strum_anim_mod
			[
				{
					type = DegenerateBlend
					id = RightArm
				}
			]
		}
	]
}
hero_body_branch = {
	type = timer_type
	id = BodyTimer
	Anim = anim_name
	Speed = Speed
	start = start
	end = end
	tempo_anim = tempo_anim
	min_time_factor = min_time_factor
	max_time_factor = max_time_factor
	allow_beat_skipping = allow_beat_skipping
	allow_tempo_override = allow_tempo_override
	anim_events = on
	[
		{
			type = source_type
			Anim = anim_name
		}
	]
}
hero_moment_branch = {
	type = timer_type
	id = momenttimer
	Anim = anim_name
	Speed = Speed
	start = start
	end = end
	tempo_anim = tempo_anim
	min_time_factor = min_time_factor
	max_time_factor = max_time_factor
	allow_beat_skipping = allow_beat_skipping
	allow_tempo_override = allow_tempo_override
	anim_events = on
	[
		{
			type = source_type
			Anim = anim_name
		}
	]
}
hero_strumming_branch = {
	type = Play
	id = StrumTimer
	Anim = strum_name
	[
		{
			type = Source
			Anim = strum_name
		}
	]
}
hero_fret_branch = {
	type = Play
	id = FretTimer
	Anim = fret_anim
	[
		{
			type = Source
			Anim = fret_anim
		}
	]
}
hero_finger_branch = {
	type = Play
	id = FingerTimer
	Anim = finger_anim
	[
		{
			type = Source
			Anim = finger_anim
		}
	]
}
hero_face_branch = {
	type = Play
	id = FacialTimer
	Anim = facial_anim
	[
		{
			type = Source
			Anim = facial_anim
		}
	]
}
vocalist_face_branch = {
	type = Play
	id = FacialTimer
	Anim = facial_anim
	[
		{
			type = Source
			Anim = facial_anim
		}
	]
}
hero_play_branch = {
	type = Play
	id = timer_id
	Anim = anim_name
	[
		{
			type = Source
			Anim = anim_name
		}
	]
}
hero_empty_branch = {
	type = Blank
}
hero_drumming_branch = {
	type = timer_type
	id = timer_id
	Anim = anim_name
	Speed = Speed
	[
		{
			type = Source
			Anim = anim_name
		}
	]
}
vocalist_static_tree = {
	type = Ik
	two_bone_chains = Singer_IK_Params_Arms
	id = Ik
	[
		{
			type = ApplyHeelDifference
			id = Heel
			[
				{
					type = TweakBones
					id = TweakBonesNode
					[
						{
							type = PartialSwitch
							state = on
							[
								{
									type = modulate
									id = vocal_face_mod
									strength = 1
									[
										{
											type = DegenerateBlend
											id = Face
										}
									]
								}
								{
									type = PartialSwitch
									state = off
									id = moment_blend
									[
										{
											type = DegenerateBlend
											id = moment_branch
										}
										{
											type = DegenerateBlend
											id = Body
										}
									]
								}
							]
						}
					]
				}
			]
		}
	]
}
drummer_static_tree = {
	type = ApplyHeelDifference
	id = Heel
	[
		{
			type = Ik
			two_bone_chains = drummer_IK_params
			id = Ik
			[
				{
					type = applydifference
					[
						{
							type = modulate
							id = FemaleDiff
							strength = 0.0
							[
								{
									type = Source
									Anim = GH_Rocker_Female_Drummer_D
								}
							]
						}
						{
							type = TweakBones
							id = TweakBonesNode
							[
								{
									type = PartialSwitch
									state = on
									[
										{
											type = DegenerateBlend
											id = Face
										}
										{
											type = PartialSwitch
											state = off
											id = faceoff_blend
											[
												{
													type = DegenerateBlend
													id = faceoff_branch
												}
												{
													type = ApplyDrumKitDifference
													id = DrumKit
													drum_kit_channel_list = $drum_kit_channel_list
													[
														{
															type = PartialSwitch
															state = off
															id = moment_blend
															[
																{
																	type = DegenerateBlend
																	id = moment_branch
																}
																{
																	type = DegenerateBlend
																	id = Body
																}
															]
														}
													]
												}
											]
										}
									]
								}
							]
						}
					]
				}
			]
		}
	]
}
drummer_Lars_static_tree = {
	type = ApplyHeelDifference
	id = Heel
	[
		{
			type = Ik
			two_bone_chains = Drummer_Lars_IK_Params
			id = Ik
			[
				{
					type = applydifference
					[
						{
							type = modulate
							id = FemaleDiff
							strength = 0.0
							[
								{
									type = Source
									Anim = GH_Rocker_Female_Drummer_D
								}
							]
						}
						{
							type = TweakBones
							id = TweakBonesNode
							[
								{
									type = PartialSwitch
									state = on
									[
										{
											type = DegenerateBlend
											id = Face
										}
										{
											type = PartialSwitch
											state = off
											id = faceoff_blend
											[
												{
													type = DegenerateBlend
													id = faceoff_branch
												}
												{
													type = ApplyDrumKitDifference
													id = DrumKit
													drum_kit_channel_list = $drum_kit_channel_list
													[
														{
															type = PartialSwitch
															state = off
															id = moment_blend
															[
																{
																	type = DegenerateBlend
																	id = moment_branch
																}
																{
																	type = DegenerateBlend
																	id = Body
																}
															]
														}
													]
												}
											]
										}
									]
								}
							]
						}
					]
				}
			]
		}
	]
}
drummer_moment_branch = {
	type = timer_type
	id = moment_timer
	Anim = anim_name
	Speed = Speed
	start = start
	end = end
	skip_beats = skip_beats
	tempo_anim = tempo_anim
	anim_events = on
	[
		{
			type = source_type
			Anim = anim_name
		}
	]
}
hero_cymbal_branch = {
	type = Play
	id = cymbal_timer_id
	Anim = cymbal_anim
	[
		{
			type = Source
			Anim = cymbal_anim
		}
	]
}
drum_kit_channel_list = [
	{
		name = tom_1
		bones = [
			Bone_Mic_Adjust_Height
		]
	}
	{
		name = tom_2
		bones = [
			Bone_Mic_Adjust_Angle
		]
	}
	{
		name = snare
		bones = [
			Bone_Mic_Stand
		]
	}
	{
		name = cymbal_hh
		bones = [
			Bone_Guitar_String_3
			Bone_Guitar_String_4
		]
	}
	{
		name = cymbal_1
		bones = [
			Bone_IK_Hand_Guitar_L
		]
	}
	{
		name = cymbal_2
		bones = [
			Bone_IK_Hand_Guitar_R
		]
	}
	{
		name = cymbal_3
		bones = [
			Bone_Guitar_String_1
		]
	}
	{
		name = kick
		bones = [
			Bone_Toe_R
			Bone_IK_Foot_Slave_R
			Bone_Mic_Adjust_Height
			Bone_Mic_Adjust_Angle
			Bone_Mic_Microphone
		]
	}
]
empty_ik_params = [
]
CAR_IK_Params = [
	{
		bone0 = Bone_Bicep_R
		bone1 = Bone_Forearm_R
		bone2 = Bone_Palm_R
		HingeAxis = (0.0, 0.0, -1.0)
		CosMaxHingeAngle = -0.96999997
		CosMinHingeAngle = 0.96999997
		boneTarget = Bone_IK_Hand_Slave_R
	}
	{
		bone0 = Bone_Bicep_L
		bone1 = Bone_Forearm_L
		bone2 = Bone_Palm_L
		HingeAxis = (0.0, 0.0, -1.0)
		CosMaxHingeAngle = -0.96999997
		CosMinHingeAngle = 0.96999997
		boneTarget = Bone_IK_Hand_Slave_L
	}
	{
		bone0 = Bone_Thigh_L
		bone1 = Bone_Knee_L
		bone2 = Bone_Ankle_L
		HingeAxis = (0.1483, 0.0, 0.98889995)
		CosMaxHingeAngle = -0.98999995
		CosMinHingeAngle = 0.96999997
		boneTarget = Bone_IK_Foot_Slave_L
	}
	{
		bone0 = Bone_Thigh_R
		bone1 = Bone_Knee_R
		bone2 = Bone_Ankle_R
		HingeAxis = (-0.1483, 0.0, 0.98889995)
		CosMaxHingeAngle = -0.98999995
		CosMinHingeAngle = 0.96999997
		boneTarget = Bone_IK_Foot_Slave_R
	}
]
guitarist_IK_Params = [
	{
		bone0 = Bone_Bicep_R
		bone1 = Bone_Forearm_R
		bone2 = Bone_Palm_R
		HingeAxis = (0.0, 0.0, -1.0)
		CosMaxHingeAngle = -0.96999997
		CosMinHingeAngle = 0.96999997
		boneTarget = Bone_IK_Hand_Guitar_R
		NewTarget = Bone_IK_Hand_Slave_R
		stretch = 1.0
	}
	{
		bone0 = Bone_Bicep_L
		bone1 = Bone_Forearm_L
		bone2 = Bone_Palm_L
		HingeAxis = (0.0, 0.1, -0.9949869)
		CosMaxHingeAngle = -0.96999997
		CosMinHingeAngle = 0.96999997
		boneTarget = Bone_IK_Hand_Guitar_L
		NewTarget = Bone_IK_Hand_Slave_L
		stretch = 1.0
	}
	{
		bone0 = Bone_Thigh_L
		bone1 = Bone_Knee_L
		bone2 = Bone_Ankle_L
		HingeAxis = (0.1483, 0.0, 0.98889995)
		CosMaxHingeAngle = -0.98999995
		CosMinHingeAngle = 0.96999997
		boneTarget = Bone_IK_Foot_Slave_L
	}
	{
		bone0 = Bone_Thigh_R
		bone1 = Bone_Knee_R
		bone2 = Bone_Ankle_R
		HingeAxis = (-0.1483, 0.0, 0.98889995)
		CosMaxHingeAngle = -0.98999995
		CosMinHingeAngle = 0.96999997
		boneTarget = Bone_IK_Foot_Slave_R
	}
]
Hero_Ik_params = [
	{
		bone0 = Bone_Bicep_R
		bone1 = Bone_Forearm_R
		bone2 = Bone_Palm_R
		HingeAxis = (0.0, 0.0, -1.0)
		CosMaxHingeAngle = -0.96999997
		CosMinHingeAngle = 0.96999997
		boneTarget = Bone_IK_Hand_Guitar_R
		NewTarget = Bone_IK_Hand_Slave_R
		stretch = 1.0
	}
	{
		bone0 = Bone_Bicep_L
		bone1 = Bone_Forearm_L
		bone2 = Bone_Palm_L
		HingeAxis = (0.0, 0.0, -1.0)
		CosMaxHingeAngle = -0.96999997
		CosMinHingeAngle = 0.96999997
		boneTarget = Bone_IK_Hand_Guitar_L
		NewTarget = Bone_IK_Hand_Slave_L
		stretch = 1.0
	}
	{
		bone0 = Bone_Thigh_L
		bone1 = Bone_Knee_L
		bone2 = Bone_Ankle_L
		HingeAxis = (0.1483, 0.0, 0.98889995)
		CosMaxHingeAngle = -0.98999995
		CosMinHingeAngle = 0.96999997
		boneTarget = Bone_IK_Foot_Slave_L
	}
	{
		bone0 = Bone_Thigh_R
		bone1 = Bone_Knee_R
		bone2 = Bone_Ankle_R
		HingeAxis = (-0.1483, 0.0, 0.98889995)
		CosMaxHingeAngle = -0.98999995
		CosMinHingeAngle = 0.96999997
		boneTarget = Bone_IK_Foot_Slave_R
	}
]
Singer_IK_Params_Arms = [
	{
		bone0 = Bone_Bicep_R
		bone1 = Bone_Forearm_R
		bone2 = Bone_Palm_R
		HingeAxis = (0.0, 0.0, -1.0)
		CosMaxHingeAngle = -0.96999997
		CosMinHingeAngle = 0.96999997
		boneTarget = Bone_IK_Hand_Slave_R
		stretch = 1.0
	}
	{
		bone0 = Bone_Bicep_L
		bone1 = Bone_Forearm_L
		bone2 = Bone_Palm_L
		HingeAxis = (0.0, 0.0, -1.0)
		CosMaxHingeAngle = -0.96999997
		CosMinHingeAngle = 0.96999997
		boneTarget = Bone_IK_Hand_Slave_L
		stretch = 1.0
	}
	{
		bone0 = Bone_Thigh_L
		bone1 = Bone_Knee_L
		bone2 = Bone_Ankle_L
		HingeAxis = (0.1483, 0.0, 0.98889995)
		CosMaxHingeAngle = -0.98999995
		CosMinHingeAngle = 0.96999997
		boneTarget = Bone_IK_Foot_Slave_L
	}
	{
		bone0 = Bone_Thigh_R
		bone1 = Bone_Knee_R
		bone2 = Bone_Ankle_R
		HingeAxis = (-0.1483, 0.0, 0.98889995)
		CosMaxHingeAngle = -0.98999995
		CosMinHingeAngle = 0.96999997
		boneTarget = Bone_IK_Foot_Slave_R
	}
]
drummer_IK_params = [
	{
		bone0 = Bone_Bicep_R
		bone1 = Bone_Forearm_R
		bone2 = Bone_Palm_R
		HingeAxis = (0.0, 0.0, -1.0)
		CosMaxHingeAngle = -0.96999997
		CosMinHingeAngle = 0.96999997
		boneTarget = Bone_IK_Hand_Slave_R
		stretch = 1.0
	}
	{
		bone0 = Bone_Bicep_L
		bone1 = Bone_Forearm_L
		bone2 = Bone_Palm_L
		HingeAxis = (0.0, 0.0, -1.0)
		CosMaxHingeAngle = -0.96999997
		CosMinHingeAngle = 0.96999997
		boneTarget = Bone_IK_Hand_Slave_L
		stretch = 1.0
	}
	{
		bone0 = Bone_Thigh_L
		bone1 = Bone_Knee_L
		bone2 = Bone_Ankle_L
		HingeAxis = (0.447, 0.0, 0.894)
		CosMaxHingeAngle = -0.98999995
		CosMinHingeAngle = 0.96999997
		boneTarget = Bone_IK_Foot_Slave_L
	}
	{
		bone0 = Bone_Thigh_R
		bone1 = Bone_Knee_R
		bone2 = Bone_Ankle_R
		HingeAxis = (-0.3511, 0.0, 0.9362999)
		CosMaxHingeAngle = -0.98999995
		CosMinHingeAngle = 0.96999997
		boneTarget = Bone_IK_Foot_Slave_R
	}
]
Drummer_Lars_IK_Params = [
	{
		bone0 = Bone_Bicep_R
		bone1 = Bone_Forearm_R
		bone2 = Bone_Palm_R
		HingeAxis = (0.0, 0.0, -1.0)
		CosMaxHingeAngle = -0.96999997
		CosMinHingeAngle = 0.96999997
		boneTarget = Bone_IK_Hand_Slave_R
		stretch = 1.0
	}
	{
		bone0 = Bone_Bicep_L
		bone1 = Bone_Forearm_L
		bone2 = Bone_Palm_L
		HingeAxis = (0.0, 0.0, -1.0)
		CosMaxHingeAngle = -0.96999997
		CosMinHingeAngle = 0.96999997
		boneTarget = Bone_IK_Hand_Slave_L
		stretch = 1.0
	}
	{
		bone0 = Bone_Thigh_L
		bone1 = Bone_Knee_L
		bone2 = Bone_Ankle_L
		HingeAxis = (0.0, 0.0, 1.0)
		CosMaxHingeAngle = -0.98999995
		CosMinHingeAngle = 0.96999997
		boneTarget = Bone_IK_Foot_Slave_L
	}
	{
		bone0 = Bone_Thigh_R
		bone1 = Bone_Knee_R
		bone2 = Bone_Ankle_R
		HingeAxis = (-0.65000004, 0.0, 0.7599)
		CosMaxHingeAngle = -0.78999996
		CosMinHingeAngle = 0.77
		boneTarget = Bone_IK_Foot_Slave_R
	}
]

script ps2_get_musician_context_data 
	switch (<name>)
		case Guitarist
		case cas_musician1
		case bassist2
		case vocalist2
		case drummer2
		asset_heap = heap_musician1
		bandmember_appearance = guitarist_appearance
		asset_slot_num = 0
		case bassist
		case cas_musician2
		case guitarist2
		asset_heap = heap_musician2
		bandmember_appearance = bassist_appearance
		asset_slot_num = 1
		case vocalist
		case cas_musician3
		asset_heap = heap_musician3
		bandmember_appearance = vocalist_appearance
		asset_slot_num = 2
		case Drummer
		case cas_musician4
		asset_heap = heap_musician4
		bandmember_appearance = drummer_appearance
		asset_slot_num = 3
		default
		printf qs(0x654293d1) n = <name>
		asset_heap = heap_musician1
		bandmember_appearance = guitarist_appearance
		asset_slot_num = 0
	endswitch
	return <...>
endscript
half_animation_enabled = 1

script enable_half_animation 
	printf \{qs(0x960d5626)}
	change \{half_animation_enabled = 1}
	SetHalfAnimationState \{enabled = 1}
endscript

script disable_half_animation 
	printf \{qs(0x4931c2f5)}
	change \{half_animation_enabled = 0}
	SetHalfAnimationState \{enabled = 0}
endscript

script get_half_animation_state 
	return \{enabled = $half_animation_enabled}
endscript
