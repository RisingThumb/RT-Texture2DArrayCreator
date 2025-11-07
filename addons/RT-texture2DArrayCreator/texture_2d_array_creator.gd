@tool
class_name Texture2DArrayGenerator
extends Node

@export var textures: Array[Texture] = []
@export var export_path = "res://addons/texture2DArrayCreator/"
@export var filename = "Shirts.res"
@export_tool_button("Make texture 2D Array", "Callable") var action = creatue_texture_2d_array

func creatue_texture_2d_array():
	if textures.is_empty():
		push_error("No textures provided")
		return null
	var images: Array[Image] = []
	for texture in textures:
		images.push_back(texture.get_image())
	
	var tex_array := Texture2DArray.new()
	tex_array.create_from_images(images);
	ResourceSaver.save(tex_array, export_path+filename, ResourceSaver.FLAG_COMPRESS)
