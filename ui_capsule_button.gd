extends CenterContainer
class_name CapsuleContainer

@onready var button: Button = $Button

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if button.is_hovered():
		GUIController.This.HOVERING_CONTAINER = self

func _on_button_pressed() -> void:
	print("Button pressed?")

func _on_button_button_up() -> void:
	print("Button released?")
