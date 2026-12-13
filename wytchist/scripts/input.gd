extends LineEdit

func _on_text_submitted(new_text: String) -> void :
	new_text.replace(" ", "")
	var Active = get_tree().get_nodes_in_group("Spells")
	for spell in Active:
		if spell.name.to_lower() == new_text.to_lower(): spell.spell()
	clear()
