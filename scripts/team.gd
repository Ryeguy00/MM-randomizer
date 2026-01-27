@tool
extends Control

@onready var team_name_label: Label = $Name
@onready var rank_left: Label = $RankLeft
@onready var rank_right: Label = $RankRight

@export var team_name: String = "Gonzaga":
	set(value):
		team_name = value
		_set_team_name_label()
@export var rank: int = 1:
	set(value):
		rank = value
		_set_rank_labels()
@export var right_side: bool = false:
	set(value):
		right_side = value
		_show_rank_on_correct_side()
@export var hide_rank: bool = false:
	set(value):
		hide_rank = value
		_show_or_hide_ranks()


func _ready() -> void:
	_set_team_name_label()
	_set_rank_labels()
	_show_rank_on_correct_side()
	_show_or_hide_ranks()

func _set_team_name_label():
	if team_name_label != null:
		team_name_label.text = team_name

func _set_rank_labels():
	if rank_left != null and rank_right != null:
		rank_left.text = str(rank)
		rank_right.text = str(rank)

func _show_rank_on_correct_side():
	if rank_left != null and rank_right != null and team_name_label != null:
		if not hide_rank:
			if right_side:
				rank_left.hide()
				rank_right.show()
				team_name_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
			else:
				rank_left.show()
				rank_right.hide()
				team_name_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT

func _show_or_hide_ranks():
	if hide_rank:
		if rank_left != null and rank_right != null and team_name_label != null:
			rank_left.hide()
			rank_right.hide()
			team_name_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	else:
		_show_rank_on_correct_side()
