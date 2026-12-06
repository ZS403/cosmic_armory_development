extends CenterContainer
class_name CapsuleContainer

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

@onready var button: Button = $Button
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var color_blur: Sprite2D = $Panel2/ColorBlur
@onready var cap_art_sprite: Sprite2D = $Panel2/CapArtSprite

@onready var resource_label : RichTextLabel = $Panel2/RichTextLabel

@export var ProjectileInSlot : PackedScene = null

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

func _ready() -> void:
	_sync_visual()

func _process(_DT : float) -> void:
	if button.is_hovered():
		GUIController.This.HOVERING_CONTAINER = self
	else:
		if GUIController.This.HOVERING_CONTAINER == self:
			GUIController.This.HOVERING_CONTAINER = null

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

func _on_button_pressed() -> void:
	#print("Button pressed?")
	
	if GUIController.This.SELECTED_CONTAINER:
		GUIController.This.SELECTED_CONTAINER._toggle_selected_visuals(false)
	
	GUIController.This.SELECTED_CONTAINER = self
	self._toggle_selected_visuals(true)

#func _on_button_button_up() -> void:
	#print("Button released?")

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

func _sync_visual():
	if ProjectileInSlot == null: return
	
	var Proj : Projectile = ProjectileInSlot.instantiate()
	
	resource_label.text = " " + str(Proj.CapResourcePrice)
	color_blur.modulate = Proj.CapColor
	cap_art_sprite.texture = Proj.CapArt

func _toggle_selected_visuals(Toggle : bool):
	if Toggle:
		pass
		animation_player.play("RESET")
		animation_player.play("selected")
	else:
		animation_player.play("RESET")
