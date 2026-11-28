extends Control

@onready var vidas: Label = $HBoxContainer/Vidas
@onready var pedras: Label = $HBoxContainer/Pedras

var totalPedras: int = 0

func _ready() -> void:
	GlobalSignals.OnHpUpdate.connect(UpdateHp)
	GlobalSignals.OnPedraColetada.connect(UpdatePedras)

func UpdateHp(hp : int):
	vidas.text = str(hp)

func UpdatePedras(valor : int) -> void:
	totalPedras += valor
	pedras.text = str(totalPedras)
