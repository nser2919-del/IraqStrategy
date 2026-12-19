extends Node

func resolve_attack(attacker_troops: int, defender_troops: int) -> Dictionary:
	var attacker_win := attacker_troops > defender_troops
	var remaining := abs(attacker_troops - defender_troops)
	return {
		"attacker_win": attacker_win,
		"remaining_troops": remaining
	}

func capture_region(attacker: Dictionary, defender: Dictionary, remaining_troops: int) -> void:
	var new_owner := str(attacker.get("owner", "player"))
	defender["owner"] = new_owner
	defender["troops"] = max(0, remaining_troops)
