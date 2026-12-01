extends CenterContainer
class_name CapsuleContainer

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

@onready var button: Button = $Button
@onready var animation_player: AnimationPlayer = $AnimationPlayer

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if GUIController.This.HOVERING_CONTAINER == self: return
	
	if button.is_hovered():
		if GUIController.This.HOVERING_CONTAINER is CapsuleContainer:
			GUIController.This.HOVERING_CONTAINER._toggle_hovering_visuals(false)
		
		GUIController.This.HOVERING_CONTAINER = self
		self._toggle_hovering_visuals(true)

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

func _on_button_pressed() -> void:
	print("Button pressed?")
	
	if GUIController.This.SELECTED_CONTAINER:
		GUIController.This.SELECTED_CONTAINER._toggle_selected_visuals(false)
	
	GUIController.This.SELECTED_CONTAINER = self
	self._toggle_selected_visuals(true)

#func _on_button_button_up() -> void:
	#print("Button released?")

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

func _toggle_selected_visuals(Toggle : bool):
	if Toggle:
		animation_player.play("button_pressed")
	else:
		animation_player.play("RESET")

func _toggle_hovering_visuals(Toggle : bool):
	if Toggle:
		animation_player.play("button_hovered")
	else:
		animation_player.play("RESET")
