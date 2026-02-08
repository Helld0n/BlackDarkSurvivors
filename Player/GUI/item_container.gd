extends TextureRect

var upgrade = null

func _ready() -> void:
	if upgrade != null:
		if upgrade in EvolutionsDb.EVOLUTIONS:
			$ItemTexture.texture = load(EvolutionsDb.EVOLUTIONS[upgrade]['icon'])
		elif upgrade in UpgradeDb.UPGRADES:
			$ItemTexture.texture = load(UpgradeDb.UPGRADES[upgrade]['icon'])
		else:
			print("Unknown upgrade ID: " + upgrade)
			$ItemTexture.texture = null
