extends Node2D

signal restart


func _on_restart_pressed() -> void:
	restart.emit()
