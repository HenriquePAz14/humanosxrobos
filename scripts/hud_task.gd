extends Control

func open(task):
	for child in get_children():
		child.queue_free()

	add_child(task)
