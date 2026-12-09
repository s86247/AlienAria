extends Control

@onready var musicsheet = $MusicSheet
@onready var note_blue = $NoteBlue
@onready var note_green = $NoteGreen
@onready var note_pink = $NotePink
@onready var note_purple = $NotePurple

var current_note = 0
var sequence = []

func _ready():
	print("CONTROL SCRIPT LOADED")
	hide()

	note_blue.hide()
	note_green.hide()
	note_pink.hide()
	note_purple.hide()

	note_blue.hide()
	note_green.hide()
	note_pink.hide()
	note_purple.hide()

func show_prompt(label := "sing"):
	musicsheet.label = label
	show()

func hide_prompt():
	hide()

func set_label(label : String):
	musicsheet.label = label

func begin_song():
	sequence.clear()
	current_note = 0
	note_blue.hide()
	note_green.hide()
	note_pink.hide()
	note_purple.hide()
	show()
	
func add_note(note_name):
	var note
	
	sequence.append(note_name)
	print(sequence)
	songs(sequence)

	match current_note:
		0:
			note = note_blue
		1:
			note = note_green
		2:
			note = note_pink
		3:
			note = note_purple
		_:
			return

	note.show()
	print(note.name)

	match note_name:
		"UP":
			note.position.y = 115
			print(note.position)

		"RIGHT":
			note.position.y = 230
			print(note.position)

		"LEFT":
			note.position.y = 345
			print(note.position)

		"DOWN":
			note.position.y = 460
			print(note.position)

	current_note += 1
	
func end_song():
	hide()
	
func songs(sequence):
	if sequence == ["UP", "UP", "DOWN", "LEFT"]:
		print("Shockwave")
	
	if sequence == ["UP", "RIGHT", "RIGHT", "DOWN"]:
		print("LOVE")
	
	if sequence == ["RIGHT", "RIGHT", "LEFT", "LEFT"]:
		print("Dance")
	
	if sequence == ["DOWN", "LEFT", "RIGHT", "UP"]:
		print("Sleep")
