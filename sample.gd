extends Node2D
var actors = ["Amber", "Glacier", "Orchid"]
var clips = ["Idle", "Run", "Jump", "Attack"]
var actor_index = 0
var clip_index = 1
func _ready():
    refresh()
func refresh():
    var frames = load("res://cast/" + actors[actor_index] + "_frames.tres")
    $Sprite.sprite_frames = frames
    $Sprite.play(clips[clip_index])
    $Title.text = actors[actor_index] + "   /   " + clips[clip_index]
func _unhandled_key_input(event):
    if not event.pressed or event.echo:
        return
    match event.keycode:
        KEY_LEFT: actor_index = wrapi(actor_index - 1, 0, actors.size())
        KEY_RIGHT: actor_index = wrapi(actor_index + 1, 0, actors.size())
        KEY_UP: clip_index = wrapi(clip_index - 1, 0, clips.size())
        KEY_DOWN: clip_index = wrapi(clip_index + 1, 0, clips.size())
        KEY_SPACE: $Sprite.stop()
        _: return
    refresh()
