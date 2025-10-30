extends Node3D

const TWEEN_DURATION := 3.0

@export var using_quat: bool = false
@onready var rotation_point_2: Marker3D = $RotationPoint2
@onready var rotation_point_1: Marker3D = $RotationPoint1


func interpolate_rotation(value):
	if using_quat:
		$CSGCylinder3D.rotation = Rotation3DHelper.slerp_rotation(rotation_point_1.rotation, rotation_point_2.rotation, value)
	else:
		$CSGCylinder3D.rotation = rotation_point_1.rotation.slerp(rotation_point_2.rotation, value)

func _ready():
	while true:
		await create_tween().tween_method(interpolate_rotation, 0.0, 1.0, TWEEN_DURATION).finished
		await create_tween().tween_method(interpolate_rotation, 1.0, 0.0, TWEEN_DURATION).finished
