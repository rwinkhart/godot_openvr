extends CanvasLayer

const ACTION_PREFIX := "/actions/godot/in/"

var controller : XRController3D

func set_controller(new_controller: XRController3D):
	if controller and controller.button_pressed.is_connected(_on_button_pressed):
		controller.button_pressed.disconnect(_on_button_pressed)
	controller = new_controller
	if controller and not controller.button_pressed.is_connected(_on_button_pressed):
		controller.button_pressed.connect(_on_button_pressed)

func _on_button_pressed(button_name: String):
	match button_name:
		"menu", ACTION_PREFIX + "menu":
			print("Menu button pressed on ", controller.name)
		"view", ACTION_PREFIX + "view":
			print("View button pressed on ", controller.name)

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if controller:
		var primary = controller.get_vector2(ACTION_PREFIX + "primary")
		$VBoxContainer/PrimaryJoyX/Value.value = 100.0 * primary.x
		$VBoxContainer/PrimaryJoyY/Value.value = 100.0 * primary.y

		var secondary = controller.get_vector2(ACTION_PREFIX + "secondary")
		$VBoxContainer/SecondaryJoyX/Value.value = 100.0 * secondary.x
		$VBoxContainer/SecondaryJoyY/Value.value = 100.0 * secondary.y

		var trigger = controller.get_float(ACTION_PREFIX + "trigger_value")
		$VBoxContainer/Trigger/Value.value = 100.0 * trigger
		$VBoxContainer/Trigger/Pressed.button_pressed = controller.is_button_pressed(ACTION_PREFIX + "trigger_click")

		var grip = controller.get_float(ACTION_PREFIX + "grip_value")
		$VBoxContainer/Grip/Value.value = 100.0 * grip
		$VBoxContainer/Grip/Pressed.button_pressed = controller.is_button_pressed(ACTION_PREFIX + "grip_click")
		$VBoxContainer/AX/Pressed.button_pressed = controller.is_button_pressed(ACTION_PREFIX + "ax")
		$VBoxContainer/BY/Pressed.button_pressed = controller.is_button_pressed(ACTION_PREFIX + "by")
		$VBoxContainer/DpadUp/Pressed.button_pressed = controller.is_button_pressed(ACTION_PREFIX + "dpad_up")
		$VBoxContainer/DpadDown/Pressed.button_pressed = controller.is_button_pressed(ACTION_PREFIX + "dpad_down")
		$VBoxContainer/DpadLeft/Pressed.button_pressed = controller.is_button_pressed(ACTION_PREFIX + "dpad_left")
		$VBoxContainer/DpadRight/Pressed.button_pressed = controller.is_button_pressed(ACTION_PREFIX + "dpad_right")
		$VBoxContainer/A/Pressed.button_pressed = controller.is_button_pressed(ACTION_PREFIX + "button_a")
		$VBoxContainer/B/Pressed.button_pressed = controller.is_button_pressed(ACTION_PREFIX + "button_b")
		$VBoxContainer/X/Pressed.button_pressed = controller.is_button_pressed(ACTION_PREFIX + "button_x")
		$VBoxContainer/Y/Pressed.button_pressed = controller.is_button_pressed(ACTION_PREFIX + "button_y")
		$VBoxContainer/Bumper/Pressed.button_pressed = controller.is_button_pressed(ACTION_PREFIX + "bumper")
		$VBoxContainer/Menu/Pressed.button_pressed = controller.is_button_pressed(ACTION_PREFIX + "menu")
		$VBoxContainer/View/Pressed.button_pressed = controller.is_button_pressed(ACTION_PREFIX + "view")
