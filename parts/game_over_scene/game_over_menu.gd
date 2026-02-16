extends CenterContainer

@onready var highscore_label: Label = $VBoxContainer/PanelContainer/MarginContainer/VBoxContainer/HighscoreLabel


func _on_retry_button_pressed() -> void:
	get_tree().reload_current_scene()


func _on_menu_button_pressed() -> void:
	get_tree().change_scene_to_file("res://screens/ui/menu.tscn")


func  _physics_process(delta: float) -> void:
	highscore_label.text = "Ваш рекорд: " + str(HighscoreManager.highscore)
