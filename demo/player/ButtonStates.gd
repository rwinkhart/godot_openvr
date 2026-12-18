extends CanvasLayer

var controller : XRController3D

func set_controller(new_controller: XRController3D):
	controller = new_controller

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if controller:
		var primary = controller.get_vector2("primary")
		$VBoxContainer/PrimaryJoyX/Value.value = 100.0 * primary.x
		$VBoxContainer/PrimaryJoyY/Value.value = 100.0 * primary.y
		
		var secondary = controller.get_vector2("secondary")
		$VBoxContainer/SecondaryJoyX/Value.value = 100.0 * secondary.x
		$VBoxContainer/SecondaryJoyY/Value.value = 100.0 * secondary.y

		var trigger = controller.get_float("trigger_value")
		$VBoxContainer/Trigger/Value.value = 100.0 * trigger
		$VBoxContainer/Trigger/Pressed.button_pressed = controller.is_button_pressed("trigger_click")

		var grip = controller.get_float("grip_value")
		$VBoxContainer/Grip/Value.value = 100.0 * grip
		$VBoxContainer/Grip/Pressed.button_pressed = controller.is_button_pressed("grip_click")
		$VBoxContainer/AX/Pressed.button_pressed = controller.is_button_pressed("ax")
		$VBoxContainer/BY/Pressed.button_pressed = controller.is_button_pressed("by")
		$VBoxContainer/DpadUp/Pressed.button_pressed = controller.is_button_pressed("dpad_up")
		$VBoxContainer/DpadDown/Pressed.button_pressed = controller.is_button_pressed("dpad_down")
		$VBoxContainer/DpadLeft/Pressed.button_pressed = controller.is_button_pressed("dpad_left")
		$VBoxContainer/DpadRight/Pressed.button_pressed = controller.is_button_pressed("dpad_right")
		$VBoxContainer/A/Pressed.button_pressed = controller.is_button_pressed("button_a")
		$VBoxContainer/B/Pressed.button_pressed = controller.is_button_pressed("button_b")
		$VBoxContainer/X/Pressed.button_pressed = controller.is_button_pressed("button_x")
		$VBoxContainer/Y/Pressed.button_pressed = controller.is_button_pressed("button_y")
		$VBoxContainer/Bumper/Pressed.button_pressed = controller.is_button_pressed("bumper")
		$VBoxContainer/Menu/Pressed.button_pressed = controller.is_button_pressed("menu")
		$VBoxContainer/View/Pressed.button_pressed = controller.is_button_pressed("view")
		
