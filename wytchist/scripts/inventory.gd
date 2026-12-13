extends MenuButton

func _on_about_to_popup() -> void :
	call_deferred("adjust")

func adjust():
	var popup = get_popup()
	popup.position = Vector2i(1100, 300)
	popup.size = Vector2i(1000, 600)
	popup.max_size = Vector2i(1000, 600)


	var cards = get_tree().get_nodes_in_group("Spells")
	for card in cards:
		if card.lvl > 0:
			popup.add_icon_check_item(resize(card.card), card.name)


func resize(tex: Texture2D):
	var img = tex.get_image()
	img.resize(160, 200, Image.INTERPOLATE_LANCZOS)
	return ImageTexture.create_from_image(img)
