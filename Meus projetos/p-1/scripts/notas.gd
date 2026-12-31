# Script para tomar notas sobre o projeto P1

# Jogo estilo formar combinações de cores - Exemplo: "grade" 5 x 5 com blocos coloridos aleatórios - o objetivo é segurar em 1 bloco, arrastá-lo em direção a outro bloco adjacente para inverter a posição de ambos - se fazendo isso se formar uma sequência (vertical ou horizontal) com ao menos 4 blocos de mesma cor, eles devem desaparecer e a estrutura de blocos será reorganizada com novos blocos de cores aleatórias sendo gerados no topo da tela - caso contrário, se nenhuma combinação for formada, então os blocos trocados irão automaticamente retornar às suas posições originais

# Como trocar a posição de um bloco? Através do mouse - clicando e arrastando na direção de um dos 4 blocos adjacentes - cima, baixo, esquerda ou direita

# Como irá funcionar a lógica de cenas? 
# 1 ) Cena principal do game: ela não terá nenhum bloco diretamente instanciado a ela - terá como algumas de suas funções, por exemplo: gerenciar a grade de blocos, pontuação, estado do jogo, etc
# 2 ) Cena do bloco: cada bloco será um botão e deve ter uma "animação" de arraste - que irá mover ao mesmo tempo, o bloco pressionado para a direção designada e o bloco que atualmente ocupa essa posição na direção onde o bloco escolhido estava 

# Passo a passo da lógica
# Gerar uma matriz 2D para a grade de blocos 
# Preencher inicialmente sem combinações
# Detectar e realizar troca 
# Verificar combinações 
# Reverter troca caso seja inválida ou destruir linha (ou coluna) e reabastecer

