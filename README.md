# HUMANOS x ROBÔS

> Jogo multiplayer 2D de impostor em desenvolvimento no **Godot 4.6**.
> Robôs vivem numa sociedade que achava que os humanos estavam extintos — até
> descobrirem um humano disfarçado entre eles. Agora ninguém sabe quem é quem.

**Status:** protótipo jogável localmente (host + cliente em `localhost`),
com o núcleo de movimentação, papéis, assassinato do Bruto e o esqueleto das
tasks por conexão. A maior parte das classes e dos sistemas da ideia original
ainda não foi implementada — veja [Estado atual](#estado-atual-o-que-está-pronto-e-o-que-não-está)
no final.

---

## A ideia

O jogo se passa numa sociedade dominada por robôs, eras depois de uma espécie
de **guerra fria entre humanos e robôs**, em que cada lado espionava,
conspirava e enfraquecia o outro num conflito velado que levou a humanidade,
aos poucos, à extinção.

Séculos depois, os cidadãos robôs (talvez de uma cidade pequena) descobrem um
humano — talvez uma criança — vivendo disfarçado de robô. Eles o prendem e
começam a desconfiar que os próprios amigos podem ser humanos disfarçados.
É aí que a partida começa.

### Objetivos

- **Robôs** vencem expulsando todos os humanos pela votação ou completando
  tasks suficientes.
- **Humanos** vencem eliminando os robôs.

### Tasks e os dois medidores

As tasks ficam em pontos espalhados pelo mapa. Ao fazer uma task, o jogador
joga um minigame **enquanto se conecta com outro jogador**, que pode aceitar
ou não a conexão — se recusar, a task falha. Existem dois tipos:

- **Tasks normais** — podem ser feitas individualmente.
- **Tasks por conexão** — exigem uma conexão entre dois indivíduos.

Dois medidores acompanham a partida *(ideia ainda em avaliação)*:

- **Medidor de sucesso** — sobe a cada task completada e nunca diminui; se
  encher, os robôs vencem. Tematicamente, mede o progresso dos robôs na
  obtenção de uma arma biológica (um vírus) criada na guerra fria contra os
  humanos.
- **Medidor de urgência** — sobe com o tempo e desce a cada task por conexão completada;
  se encher, os humanos vencem. Tematicamente, mede o progresso dos humanos
  na obtenção de uma mega bomba eletromagnética (PEM) criada na guerra fria
  contra os robôs.

### Classes humanas

Os humanos se dividem em grupos, cada um com um jeito próprio de matar — e
cada jeito deixa uma **pista diferente no corpo**, para os robôs investigarem:

- **Nerds** — matam robôs conseguindo o **IP** deles por uma conexão, e podem
  monitorar quantas conexões cada jogador fez. Robôs mortos assim ficam com
  **tela azul no display e membros bugados**, e deixam na sucata o \*\*registro
  de conexões\*\*, que pode identificar o assassino.
    - *Programador* — uma vez por partida, pode reprogramar um robô para virar
    um antropocentrista em vez de matá-lo.
    - *Hacker* — esconde a identidade de dois jogadores por rodada, modificando
    as vozes e os nomes na reunião (com nomes fictícios para dar para
    discutir sem saber quem é quem).
- **Brutos** — matam diretamente, destruindo o hardware, respeitando um tempo
  de recarga entre assassinatos. Robôs mortos assim ficam com a \*\*lataria
  amassada e peças espalhadas pelo chão\*\*.
    - *Irmão mais velho* (e o mais novo) — pode marcar um robô com o símbolo da vingança; se for votado na reunião, a criança capturada se liberta, mata o robô marcado e rouba a carcaça para se disfarçar, passando a controlá-la *(em avaliação)*.
- **Ardilosos** *(em avaliação)* — sabotam tasks comuns de um jeito que machuca
  o robô que for fazê-la; um robô que fizer duas tasks sabotadas morre, com
  uma morte personalizada por tipo de task, identificável pelos outros.

### Classes robôs

- **Antropocentrista** — apesar de robô, acredita na superioridade humana.
  Joga no time dos humanos e perde automaticamente se não restar nenhum
  humano vivo, mesmo que ele próprio esteja vivo.
- **Mente encapsulável** — pode controlar diversas carcaças de robôs
  espalhadas pelo mapa, "saltando" a mente entre elas.
- **Interceptador de rede** — pode acessar as câmeras remotamente e conversar
  à distância com outro jogador à sua escolha.

### Mecânicas de mapa

- **Detector de calor corporal** — relíquia da guerra fria usada para detectar
  espiões dos dois lados. Já desgastada, tem **um único uso**: humanos são
  quentes no corpo todo; robôs, só no processador e no cabeamento.
- **Teste RE-CAPTCHA** — dá acesso a certos recursos apenas para humanos
  (teleportes, por exemplo).

---

## Como rodar o protótipo

Requer **Godot 4.6**. Abra o projeto e rode a cena principal
(`main_menu.tscn`), ou pelo terminal:

```sh
godot --path .
```

Para testar o multiplayer, abra **duas instâncias** do jogo na mesma máquina:

1. Na primeira, clique em **Criar Sala** — você vira o host (e, no estado
   atual do protótipo, o humano).
2. Na segunda, clique em **Entrar na Sala** — ela conecta em
   `localhost:42069` e entra como robô.

### Controles

| Tecla | Ação |
| --- | --- |
| `WASD` ou setas | Mover |
| `E` (ou espaço) | Interagir com a task |
| `Q` | Atacar (Bruto), quando há um alvo no alcance |

---

## Estrutura do projeto

```
scripts/
  networkhandler.gd      Autoload: cria servidor/cliente ENet (localhost:42069)
  main_menu.gd           Menu: criar sala, entrar na sala, sair
  main.gd                Cena do jogo; host spawna o próprio jogador
  multiplayer_spawner.gd Spawna um jogador para cada peer que conecta
  bases/
    character.gd         BasePlayer: base comum dos papéis (tipo e classe)
    humano.gd            Humano (por enquanto só o esqueleto)
    humano_bruto.gd      Bruto: alvo mais próximo, destaque e assassinato
    robo.gd              Robô: estado vivo/morto e sprite de sucata
    network_player.gd    O jogador na rede: movimento, câmera, RPCs, seleção
  area_2d.gd             Ponto de task no mapa; escolhe com quem conectar
  controltask.gd         Tela da task: solicitar/cancelar conexão
  selecao.gd             Tela de seleção de classe
  hud_manager.gd         HUD: botões de interagir/atacar e cooldown
Cenas/Tasks/taskteste.tscn  Tela de teste da task por conexão
call.tscn                   Tela de "ligação" de solicitação de conexão
selecao.tscn                Tela de seleção de classe
```

O papel de cada jogador é um objeto (`BasePlayer` e suas subclasses) ligado ao
`network_player.gd`, que cuida de movimento, autoridade de rede e RPCs
(`morrer` e `ligacao`). Posição e direção do sprite são replicadas por
`MultiplayerSynchronizer`.

---

## Estado atual: o que está pronto e o que não está

Levantamento feito a partir do código do repositório em dezembro de 2026.

### ✅ Pronto / funcionando no protótipo

- **Menu e conexão local** — criar sala, entrar na sala e sair; servidor e
  cliente ENet em `localhost:42069`.
- **Spawn multiplayer** — cada peer que conecta ganha um jogador com sua
  autoridade; posição e `flip_h` do sprite replicam para os outros.
- **Movimentação e câmera** — WASD/setas, com a câmera ativa só no jogador
  local.
- **Papéis básicos** — host entra como humano, quem conecta entra como robô;
  tela de seleção de classe ao entrar.
- **Bruto (a única classe jogável)** — detecta robôs no alcance, destaca o
  alvo mais próximo com shader, mata com `Q` ou pelo botão da HUD, com
  **cooldown de 10 segundos** e contador no botão.
- **Morte do robô** — via RPC para todos os peers; o sprite vira sucata.
- **Esqueleto da task por conexão** — ponto de task no mapa, interação com
  `E`, tela de task que escolhe outro jogador e envia a solicitação de
  conexão por RPC; o outro jogador recebe a tela de "ligação".
- **HUD** — botões de interagir e atacar que refletem alcance, alvo e
  cooldown.

### 🟡 Parcial / só o esqueleto

- **Task por conexão** — a solicitação chega, mas os botões **Atender** e
  **Recusar** da tela de ligação ainda não fazem nada; não há minigame, nem
  sucesso/falha da task.
- **Seleção de classe** — a tela existe, mas só oferece **Bruto** para humanos
  e **Robô** genérico para robôs. O papel também não é sorteado: host é
  sempre humano e cliente é sempre robô, então ainda não há impostor oculto
  de verdade.
- **Mapa e arte** — um cenário de teste com fundo provisório (cafeteria da
  Skeld), uma mesa, dois robôs NPC parados e sprites temporários.
- **GodotSteam** — o addon está no projeto, mas nenhum script o usa ainda
  (e o plugin do editor dá erro ao abrir o projeto). Multiplayer online de
  verdade, fora do `localhost`, ainda não existe.
- **Morte** — o robô morto vira sucata, mas continua podendo se mover; não há
  estado de fantasma/espectador, nem pistas diferenciadas por tipo de
  assassinato (tela azul, lataria amassada etc.).

### ❌ Ainda não implementado (da ideia original)

- **Reunião e votação** — expulsar humanos pela votação, discussão, nomes e
  vozes.
- **Condições de vitória/derrota** e os **medidores de urgência e sucesso**
  (PEM x arma biológica).
- **Classes humanas**: Nerds (roubo de IP, registro de conexões), Programador,
  Hacker, Irmão mais velho e Ardilosos (sabotagem de tasks).
- **Classes robôs**: Antropocentrista, Mente encapsulável e Interceptador de
  rede.
- **Tasks de verdade**: minigames, tasks normais individuais, intensidades de
  conexão (rápida/profunda) e consequências de recusar uma conexão.
- **Mecânicas de mapa**: detector de calor corporal e teste RE-CAPTCHA.
- **Lore no jogo**: cutscene inicial, cidade dos robôs e a descoberta do
  humano disfarçado.
- **Online além do localhost**: IP digitável, lobby, Steam ou qualquer forma
  de jogar entre máquinas diferentes.