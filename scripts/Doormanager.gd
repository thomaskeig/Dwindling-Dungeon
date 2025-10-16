extends Node

var list_of_open_doors = []

func register_door_opened(uid: String):
	list_of_open_doors.append(uid)

func find_by_uid(root: Node, wanted: String) -> Node:
	for n in root.get_tree().get_nodes_in_group("has_uid"):
		if "uid" in n and n.uid == wanted:
			return n
	return null

func is_open(uid: String) -> bool:
	return list_of_open_doors.has(uid)
