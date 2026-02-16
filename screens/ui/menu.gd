extends Control

@onready var highscore_label: Label = $CenterContainer/MainUiContainer/PanelContainer/MarginContainer/VBoxContainer/VBoxContainer/HighscoreLabel
@onready var ip_address_line_edit: LineEdit = $CenterContainer/MainUiContainer/PanelContainer/MarginContainer/VBoxContainer/VBoxContainer/IpAddressLineEdit

const PORT: int = 7890


func _on_play_button_pressed() -> void:
	if ip_address_line_edit.text.is_empty():
		host_game()
	else:
		connect_to_game(ip_address_line_edit.text)
	get_tree().change_scene_to_file("res://screens/game/main.tscn")


func _on_exit_button_pressed() -> void:
	get_tree().quit()


func _ready() -> void:
	highscore_label.text = "Рекорд: " + str(HighscoreManager.highscore)


func host_game():
	var peer = ENetMultiplayerPeer.new()
	peer.create_server(PORT)
	if peer.get_connection_status() == MultiplayerPeer.CONNECTION_DISCONNECTED:
		return
	multiplayer.multiplayer_peer = peer
	
	
func connect_to_game(ip_address: String):
	var peer = ENetMultiplayerPeer.new()
	peer.create_client(ip_address, PORT)
	if peer.get_connection_status() == MultiplayerPeer.CONNECTION_DISCONNECTED:
		return
	multiplayer.multiplayer_peer = peer
