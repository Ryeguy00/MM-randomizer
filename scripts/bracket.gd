extends ColorRect

@onready var round_1: Node2D = $Round1
@onready var round_2: Node2D = $Round2
@onready var round_3: Node2D = $Round3
@onready var round_4: Node2D = $Round4
@onready var round_5: Node2D = $Round5
@onready var finals: Node2D = $Finals
@onready var champion: Node2D = $Champion

@onready var r1_teams: Array[Node] = round_1.get_children()
@onready var r2_teams: Array[Node] = round_2.get_children()
@onready var r3_teams: Array[Node] = round_3.get_children()
@onready var r4_teams: Array[Node] = round_4.get_children()
@onready var r5_teams: Array[Node] = round_5.get_children()
@onready var final_teams: Array[Node] = finals.get_children()
@onready var champion_team: Array[Node] = champion.get_children()

@onready var all_rounds: Array = [r1_teams, r2_teams, r3_teams, r4_teams, r5_teams, final_teams, champion_team]

var all_team_names: Array[String]

func _ready() -> void:
	randomize()
	clear()
	
	for team in r1_teams:
		all_team_names.append(team.team_name)
	all_team_names.sort()

func clear():
	round_2.hide()
	round_3.hide()
	round_4.hide()
	round_5.hide()
	finals.hide()
	champion.hide()

func randomize_bracket(winner: String):
	var current_round = 0
	while current_round < all_rounds.size() - 1:
		var i = 0
		#print("round " + str(i) + ": " + str(64 / pow(2, current_round)))
		while i < 64 / pow(2, current_round):
			# check if team 1 is the user chosen winner
			if all_rounds[current_round][i].team_name == winner:
				all_rounds[current_round+1][i/2].team_name = winner
				all_rounds[current_round+1][i/2].rank = all_rounds[current_round][i].rank
			# check if team 2 is the user chosen winner
			elif all_rounds[current_round][i+1].team_name == winner:
				all_rounds[current_round+1][i/2].team_name = winner
				all_rounds[current_round+1][i/2].rank = all_rounds[current_round][i+1].rank
			# otherwise just randomly pick between the two teams
			else:
				var random_winner = randi() % 2
				all_rounds[current_round+1][i/2].team_name = all_rounds[current_round][i+random_winner].team_name
				all_rounds[current_round+1][i/2].rank = all_rounds[current_round][i+random_winner].rank
			i = i + 2
		current_round = current_round + 1
	show_results()

func show_results():
	round_2.show()
	round_3.show()
	round_4.show()
	round_5.show()
	finals.show()
	champion.show()
