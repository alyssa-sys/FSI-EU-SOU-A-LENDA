# FSI-EU-SOU-A-LENDA

A Última Luz

Jogo de sobrevivência em 2D, visto de cima, feito na Godot 4 como trabalho da disciplina, com tema inspirado no livro Eu Sou a Lenda, de Richard Matheson.

Jogar no navegador: https://alyssa-sys.github.io/FSI-EU-SOU-A-LENDA/jogo/index.html
Site do jogo: https://alyssa-sys.github.io/FSI-EU-SOU-A-LENDA/

História

Na vila Comori, uma gripe forte se espalhou pela cidade e a prefeitura distribuiu um antiviral experimental, o Soro L-7. O soro tinha um defeito: quem o tomou ficou pálido, sensível à luz e, à noite, faminto e agressivo.

Você é Rafael Medson, farmacêutico, imune à praga e culpado por ter ajudado a distribuir as doses. De dia os infectados dormem e a vila pode ser explorada. À noite eles acordam. Rafael precisa encontrar pistas, juntar os ingredientes do antídoto e levá-lo até a igreja antes que a noite vença.

Objetivo

Explorar a vila, coletar ampolas e garrafas, achar os ingredientes do antídoto, montá-lo e espalhá-lo pela cidade a partir da igreja. Ninguém é morto no jogo: os infectados só podem ser dormidos ou distraídos.

Final bom: o antídoto é montado, e os moradores voltam ao normal.
Final ruim: Rafael perde os 3 corações e não consegue salvar a vila Comori.
Como jogar
Tecla	Ação
Setas ou W A S D	Andar
E	Interagir (ler bilhetes, abrir o cofre, usar a bancada)
Q	Usar uma ampola: os infectados por perto dormem por alguns segundos
F + mouse	Jogar uma garrafa na direção do mouse: o barulho atrai os infectados para longe

Itens do jogo:

Ampola: sedativo. Faz o infectado dormir.
Garrafa: distração. O barulho atrai os infectados que estão perto de onde ela cai.
Corações: Rafael tem 3. Cada contato com um infectado tira 1 e empurra Rafael para trás.
Ingredientes do antídoto: itens de missão, separados dos itens de defesa. Ficam em lugares da vila e precisam ser levados ate o altar da igreja.

O dia e a noite se alternam sozinhos, e a tela escurece à noite.

Como rodar o projeto
Instale a Godot 4 (https://godotengine.org).
Clone este repositório: git clone https://github.com/alyssa-sys/FSI-EU-SOU-A-LENDA.git
Abra a Godot, clique em Importar e escolha o arquivo project.godot da pasta do jogo.
Aperte F5 para jogar.

Para jogar sem instalar nada, use o link do navegador no começo deste arquivo.

Tecnologias
Godot 4 e GDScript
Exportação para Web (HTML5) publicada no GitHub Pages
Site em HTML e CSS
Estrutura do repositório
jogo/: versão exportada para a Web, usada pelo site
Pastas do projeto Godot: cenas (scenes), scripts (scripts) e arte (art)
Créditos
Tiles, móveis, itens e poções: Farm RPG - Tiny Asset Pack, de EmanuelleDev (https://emanuelledev.itch.io).