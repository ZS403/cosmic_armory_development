extends RigidBody2D
class_name GameRigidBody

var CollisionShape : CollisionShape2D = null
@onready var broken_sprite: Sprite2D = $BrokenSprite

var MaxHealth : float = 0.0
@export var Health : float = 5.0:
	set(new_health):
		Health = max(0, new_health)
		
		var RatioToFullHealth = MaxHealth / Health
		
		_set_broken_sprite(0)
		
		if RatioToFullHealth < 0.75:
			_set_broken_sprite(1)
		elif RatioToFullHealth < 0.5:
			_set_broken_sprite(2)
		elif RatioToFullHealth < 0.25:
			_set_broken_sprite(3)
	get:
		return Health

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

const BROKEN_1 = preload("uid://dl1mq3vtuufop")
const BROKEN_2 = preload("uid://cbg28rc6grxk5")
const BROKEN_3 = preload("uid://dgenno7ti2mtc")

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

func _ready() -> void:
	CollisionShape = self.find_child("CollisionShape2D")
	MaxHealth = Health
	
	_set_broken_sprite(0)

func _process(delta: float) -> void:
	pass

func _integrate_forces(state : PhysicsDirectBodyState2D) -> void:
	var ContactCount = state.get_contact_count()
	var TotalImpulse := Vector2.ZERO
	
	for i in range(ContactCount):
		var Imp := state.get_contact_impulse(i)
		TotalImpulse += Imp
	
	var ImpulseMagnitude := TotalImpulse.length()
	
	print(ImpulseMagnitude)

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

func _set_broken_sprite(integer : int):
	var Chosen = null
	
	if integer == 1:
		Chosen = BROKEN_1
	elif integer == 2:
		Chosen = BROKEN_2
	elif integer == 3:
		Chosen = BROKEN_3
	
	broken_sprite.texture = Chosen
