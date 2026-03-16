extends Control

@onready var sub_viewport: SubViewport = $SubViewportContainer/SubViewport
@onready var file_dialog: FileDialog = $FileDialog
@onready var bracket: ColorRect = $SubViewportContainer/SubViewport/BracketBackground
@onready var winner_dropdown: OptionButton = $TopMenu/WinnerDropdown

func _ready() -> void:
	winner_dropdown.clear()
	winner_dropdown.add_item("Random", 0)
	
	for i in range(64):
		winner_dropdown.add_item(bracket.all_team_names[i], i+1)

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_cancel"):
		get_tree().quit()
	pass


func _on_save_button_pressed() -> void:
	# Set the default filename
	file_dialog.current_file = "bracket_2026.png"
	# Set the starting directory (optional, e.g., Downloads folder)
	file_dialog.current_dir = OS.get_system_dir(OS.SYSTEM_DIR_DOWNLOADS)
	# Show file dialog box
	file_dialog.popup_centered()


func _on_file_dialog_file_selected(path: String) -> void:
	# Wait for the frame to render
	await RenderingServer.frame_post_draw
	
	# Get the image from the viewport
	var img = sub_viewport.get_texture().get_image()
	
	# Save the image
	img.save_png(path)


func _on_randomize_button_pressed() -> void:
	var index = winner_dropdown.selected
	var chosen_winner = winner_dropdown.get_item_text(index)
	bracket.randomize_bracket(chosen_winner)
