extends GameRigidBody
class_name AlienRigidBody

func _super_on_death():
	GameController.This.CurrentKills += 1

func _on_body_entered(body: Node) -> void:
	var Speed = abs(self.linear_velocity.length()) + abs(self.angular_velocity)
	
	if body is GameRigidBody:
		Speed += body.LastFrameVelocity.length()
	
	print("ALIEN BODY DETECTED")
	
	Speed *= 1.0
	
	var ForceRatio = smoothstep(0, 1000, Speed)
	if Debug: print(ForceRatio)
	
	var Damage = ForceRatio * 5.0
	
	Health -= Damage
