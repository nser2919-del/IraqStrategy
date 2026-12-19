extends Node

func collect_income(state: Node) -> int:
	var total := 0
	for region in state.regions:
		if typeof(region) == TYPE_DICTIONARY and region.get("owner", "") == "player":
			total += int(region.get("economy", 0)) * 10
	state.treasury += total
	return total

func recruit_troops(state: Node, region: Dictionary, count: int, cost_per_troop: int = 1) -> bool:
	var cost := count * cost_per_troop
	if count <= 0 or state.treasury < cost:
		return false
	state.treasury -= cost
	region["troops"] = int(region.get("troops", 0)) + count
	return true
