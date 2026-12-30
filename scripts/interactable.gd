class_name LabInteractable
extends StaticBody3D

signal activated(title: String, body: String)

@export var prompt_text: String = "Interagieren"
@export var document_title: String = "Aktennotiz"
@export var document_body: String = ""


func get_prompt() -> String:
	return prompt_text


func interact(_source: Node) -> void:
	activated.emit(document_title, document_body)
