# Script para tomar notas sobre o projeto P1

# Jogo estilo formar combinações de cores - Exemplo: "grade" 5 x 5 com blocos coloridos aleatórios - o objetivo é segurar em 1 bloco, arrastá-lo em direção a outro bloco adjacente para inverter a posição de ambos - ao repetir isso até que seja formada uma linha ou coluna com 4 blocos idênticos - ela desaparecerá - e novos 4 blocos com cores aleatórias imediatamente vão substituir essas posições

# Como trocar a posição de um bloco? Através do mouse - clicando e arrastando na direção de um dos 4 blocos adjacentes - cima, baixo, esquerda ou direita

# Como irá funcionar a lógica de cenas? 
# 1 ) Cena principal do game: ela não terá nenhum bloco diretamente instanciado a ela 
# 2 ) Cena do bloco: cada cor diferente de bloco (4 no total) vai implicar em uma cena única - Exemplo: cena_bloco_azul, cena_bloco_vermelho, cena_bloco_verde, cena_bloco_amarelo - cada bloco será um botão e deve ter uma "animação" de arraste - que irá mover ao mesmo tempo, o bloco pressionado para a direção designada e o bloco que atualmente ocupa essa posição na direção onde o bloco escolhido estava 
# 3 ) Cena verificador de sequências: objeto responsável por percorrer cada coluna e cada linha da grade de blocos a cada alteração feita para verificar se existem 4 cenas de mesmo nome juntas - ou seja - se existem 4 blocos com a mesma cor juntos

# Função de cada cena:
# 1 ) Game: palco para o jogo / instanciar os blocos 
# 2 ) Bloco: objeto que será movido pelo player 
# 3 ) Verificador de sequências: verificar na cena player se a grade de blocos forma alguma sequência e apagá-la 
