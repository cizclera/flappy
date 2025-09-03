extends Node2D

var vieheight : int = 900
var viewwidth : int = 500

var pipesArr : Array
var pipenode = preload("res://scenes/pillars.tscn")
var PIPESPEED : float = 100
const PIPESDELAY : int = 200

var gamerunning : bool = false
var gameover : bool = false

var score : int


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	startgame()


func startgame():
	spawnplayer()
	gamerunning = true
	gameover = false
	$player.flying = true
	pipesArr.clear()
	score = 0
	$gameOver.hide()
	$HUD/Score.text = "SCORE: " + str(score)
	$pipetimer.start()
	get_tree().call_group("pipes", "queue_free")
	spawnpipes()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if gamerunning == true:
		for pipe in pipesArr:
			pipe.position.x -= PIPESPEED * delta
	
	# check for out of bounds
	if $player.position.y < 0.0 or $player.position.y > 740.0:
		stopgame()


func spawnplayer():
	$player.position.x = 100
	$player.position.y = 300


func spawnpipes():
	var pipeinstance = pipenode.instantiate()
	pipeinstance.position.x = 400 + PIPESDELAY
	pipeinstance.position.y = randi_range(200, 600)
	pipeinstance.hit.connect(oncollision)
	pipeinstance.scored.connect(onscore)
	add_child(pipeinstance)
	pipesArr.append(pipeinstance)


func _on_pipetimer_timeout() -> void:
	spawnpipes()


func stopgame():
	$pipetimer.stop()
	gameover = true
	gamerunning = false
	$player.flying = false
	$gameOver.show()
	$gameOver/score.text = "SCORE: " + str(score)


func oncollision():
	stopgame()

func onscore():
	print(str("scored point"))
	score += 1
	$HUD/Score.text = "SCORE: " + str(score)
	$scoresound.play()
 

func _on_game_over_restart() -> void:
	startgame()
