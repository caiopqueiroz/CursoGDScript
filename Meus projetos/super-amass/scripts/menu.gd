extends MarginContainer


var botoes: Array[Button]
var cenas: Dictionary = {
	
	'Jogar': 'res://cenas/game.tscn',
	'Bestiario': 'res://cenas/bestiario.tscn',
	'Emblemas': 'res://cenas/game.tscn',
	'Sair': ''
}


func _ready() -> void:
	
	definindo_foco_botao()
	
	conectando_botoes_as_cenas()
	

func trocar_cena(caminho: String) -> void:
	
	if caminho != "":
		
		get_tree().change_scene_to_file(caminho)
	else:
		
		get_tree().quit()	

func definindo_foco_botao() -> void:
	
	# A função assign está sendo usada para preencher o vetor botoes com os elementos do grupo Botoes, ela converte e valida cada elemento para garantir que ele tenha o mesmo tipo do vetor
	
	botoes.assign(get_tree().get_nodes_in_group('Botoes'))
	
	for botao in botoes:
		
		if botao.name == 'Jogar':
			
			botao.grab_focus()

func conectando_botoes_as_cenas() -> void:
	
	for botao in botoes:
		
		if botao is BaseButton and cenas.has(botao.name):
			
			var caminho: String = cenas[botao.name]
			
			# o método connect é uma forma de conectar sinais através de código, sem intermédio do editor - nesse exemplo: para cada botão no vetor botoes, estou conectando o sinal pressed a uma função criada por mim: a função trocar_cena
			
			# assim, sempre que esse botão for pressionado pelo jogador, o que vai disparar é a função trocar_cena
			
			# a função bind funciona como um meio para enviar parâmetros por um sinal que normalmente não envia nada, por exemplo: o sinal pressed não envia nenhum parâmetro quando é conectado, assim, como nesse caso precisamoms de um caminho para a respectiva cena, usamos a função bind, que 'amarra' ao sinal o parãmetro que precisamos - seu uso é necessário sempre que precisarmos que o sinal conectado  envie algum parâmetro para a função que iremos chamar
			
			botao.pressed.connect(trocar_cena.bind(caminho))
