class_name InputCaptureManager
extends Node

signal capture_state_changed(is_captured: bool)

@export var toggle_action: StringName = &"escape"
@export var recapture_on_click: bool = true
@export var capture_on_ready: bool = true
@export var block_keyboard_when_uncaptured: bool = true

var is_captured: bool = false


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	
	if capture_on_ready:
		set_captured(true)
	else:
		set_captured(false)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed(toggle_action):
		set_captured(not is_captured)
		get_viewport().set_input_as_handled()
		return

	if not is_captured and recapture_on_click:
		if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
			set_captured(true)
			get_viewport().set_input_as_handled()
			return

	if not is_captured and block_keyboard_when_uncaptured:
		if event is InputEventKey:
			get_viewport().set_input_as_handled()


func set_captured(capture: bool) -> void:
	is_captured = capture
	
	if is_captured:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		var focused_control := get_viewport().gui_get_focus_owner()
		if focused_control:
			focused_control.release_focus()
	else:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		
	capture_state_changed.emit(is_captured)


func can_process_gameplay_input() -> bool:
	return is_captured
