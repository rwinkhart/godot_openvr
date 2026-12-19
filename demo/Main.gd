extends Node3D

@onready var _button_panel_screen: MeshInstance3D = $ButtonPanel/Screen
@onready var _button_panel_viewport: SubViewport = $ButtonPanel/Viewport

func _process(_delta):
	# Test for escape to close application, space to reset our reference frame
	if (Input.is_key_pressed(KEY_ESCAPE)):
		get_tree().quit()
	elif (Input.is_key_pressed(KEY_SPACE)):
		# Calling center_on_hmd will cause the ARVRServer to adjust all tracking data so the player is centered on the origin point looking forward
		XRServer.center_on_hmd(XRServer.RESET_FULL_ROTATION, true)

# Called when the node enters the scene tree for the first time.
func _ready():
	OpenVRInterface.start_xr()
	_setup_button_panel()

func _setup_button_panel():
	var material := StandardMaterial3D.new()
	material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	material.cull_mode = BaseMaterial3D.CULL_DISABLED
	material.albedo_texture = _button_panel_viewport.get_texture()
	_button_panel_screen.material_override = material

	_button_panel_viewport.get_node("ButtonStates").set_controller($OVRFirstPerson/Right_Hand)

func _on_Right_Hand_action_pressed(action):
	print("Action pressed " + action)
	$Player/Right_Hand.trigger_haptic("/actions/godot/out/haptic", 1.0, 4.0, 1.0)

#func _on_Toggle_Guardian_pressed():
#	$Player/Guardian.visible = !$Player/Guardian.visible
