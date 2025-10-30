class_name Rotation3DHelper
	
static func slerp_rotation(from: Vector3, to: Vector3, weight: float) -> Vector3:
	var from_as_quaternion := Quaternion.from_euler(from)
	var to_as_quaternion := Quaternion.from_euler(to)
	var result_as_quaternion := from_as_quaternion.slerp(to_as_quaternion, weight)
	return result_as_quaternion.get_euler()
