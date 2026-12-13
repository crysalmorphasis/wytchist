extends LineEdit


func _on_text_submitted(new_text: String) -> void:
	new_text = new_text.replace(" ", "")
	var spells = get_tree().get_nodes_in_group("Spells")
	for spell in spells:
		if new_text.to_lower() == spell.name.to_lower():
			spell.spell()
	clear()
