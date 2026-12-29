extends Node
## Autoload `Lang`: idioma do jogo. Os textos no código e nas cenas são em inglês (padrão); o português vem
## de `PT`. Texto fixo em Label/Button é traduzido sozinho pelo Godot; texto montado com % passa por tr().
## A escolha (botão na tela inicial) fica salva em user://language.cfg.

const SETTINGS := "user://language.cfg"

const PT := {
	"%d per %ss": "%d em %ss",
	"LEVEL %d": "NÍVEL %d",
	"+%d max health": "+%d de vida máxima",
	"+%d speed": "+%d de velocidade",
	"+%d healing": "+%d de cura",
	"+%d damage per bullet": "+%d de dano por bala",
	"+%d defense, +%d health": "+%d defesa, +%d vida",
	"-%d%% time between shots": "-%d%% de tempo entre tiros",
	"+%d healing, -%d%% wait": "+%d cura, -%d%% de espera",
	"Level %d": "Nível %d",
	"Horde %d": "Horda %d",
	"It caught you in horde %d": "Ela te alcançou na horda %d",
	"It caught you before Anubis": "Ela te alcançou diante do Anúbis",
	"THE CURSE GOES ON": "A MALDIÇÃO CONTINUA",
	"THE CURSE IS BROKEN": "A MALDIÇÃO FOI QUEBRADA",
	"The desert is at peace. Thanks to you.": "O deserto está em paz. Graças a você.",
	"ANUBIS": "ANÚBIS",
	"THE END": "FIM",
	"Back to Menu": "Voltar ao Início",
	"You gained": "Você ganhou",
	"Move faster across\nthe desert": "Ande mais rápido\npelo deserto",
	"Power": "Força",
	"Each bullet deals\nmore damage": "Cada bala tira\nmais vida",
	"Rapid Fire": "Rajada",
	"Fire more shots\nper second": "Dispare mais tiros\npor segundo",
	"Resistance": "Resistência",
	"Take less damage and\nhave more health": "Leve menos dano e\ntenha mais vida",
	"Regeneration": "Regeneração",
	"Recover more health\nin less time": "Recupere mais vida\nem menos tempo",
	"Select": "Selecionar",
	"Rotate your device\nto play in landscape": "Gire o aparelho\npara jogar deitado",
	"DESERT HORDES": "HORDAS DO DESERTO",
	"You opened the tomb. Now survive it.": "Você abriu a tumba. Agora aguente.",
	"START GAME": "INICIAR JOGO",
	"SETTINGS": "CONFIGURAÇÕES",
	"GAME PAUSED": "JOGO PAUSADO",
	"Resume game": "Continuar o jogo",
	"Quit to menu": "Sair para o menu",
	"Came for the gold.\nStayed for the fight.": "Veio pelo ouro.\nFicou pela briga.",
	"Read the warning on the tomb.\nWent in anyway.": "Leu o aviso na tumba.\nEntrou mesmo assim.",
	"CHOOSE CHARACTER": "ESCOLHER PERSONAGEM",
	"Pick your character": "Escolha seu personagem",
	"START": "INICIAR",
	"Loading...": "Carregando...",
	"Sound on/off (M)": "Som ligado/desligado (M)",
	"PLAYER": "JOGADOR",
	"ENEMIES": "INIMIGOS",
	"BOSS": "CHEFE",
	"SOUNDS": "SONS",
	"Attributes": "Atributos",
	"Experience": "Experiência",
	"Start of the game": "Início da partida",
	"Cards": "Cartas",
	"Bonus per level": "Bônus por nível",
	"Hordes": "Hordas",
	"Reinforcements": "Reforços",
	"Ambience": "Ambiente",
	"Effects": "Efeitos",
	"Boss": "Chefe",
	"Level 2 to 4": "Nível 2 a 4",
	"Level 5 to 8": "Nível 5 a 8",
	"Level 9 and up": "Nível 9 ou mais",
	"Reset all": "Resetar tudo",
	"Horde summary": "Resumo das hordas",
	"Horde": "Horda",
	"Enemies": "Inimigos",
	"muted": "mudo",
	"Sound is off: turn it on with the button on the right.": "O som está desligado: ligue no botão à direita.",
	"Health": "Vida",
	"Speed": "Velocidade",
	"Damage": "Dano",
	"Healing": "Cura",
	"Shot damage": "Dano do tiro",
	"Damage protection": "Proteção contra dano",
	"Time between shots": "Tempo entre tiros",
	"Healing: amount": "Cura: quanto recupera",
	"Healing: every": "Cura: a cada",
	"Damage that gets through": "Dano que passa da proteção",
	"Experience per enemy": "Experiência por inimigo",
	"Experience for level 2": "Experiência para o nível 2",
	"Each level needs more": "Cada nível pede mais",
	"Player level": "Nível do jogador",
	"Power (shot damage)": "Força (dano do tiro)",
	"Resistance (protection)": "Resistência (proteção)",
	"Resistance (extra health)": "Resistência (vida extra)",
	"Rapid Fire (shoots faster)": "Rajada (atira mais rápido)",
	"Regeneration (extra healing)": "Regeneração (cura extra)",
	"Regeneration (heals faster)": "Regeneração (cura mais rápido)",
	"Enemies in the first horde": "Quantos na primeira horda",
	"Extra enemies per horde": "Quantos a mais a cada horda",
	"Maximum in a horde": "Máximo em uma horda",
	"Starting speed": "Velocidade no começo",
	"Faster each horde": "Mais rápidos a cada horda",
	"Starting damage": "Dano no começo",
	"Stronger each horde": "Mais fortes a cada horda",
	"Starting health": "Vida no começo",
	"More health each horde": "Mais vida a cada horda",
	"Grenades per game (up to)": "Granadas por partida (até)",
	"Swings the axe every": "Bate com o machado a cada",
	"Leaps every": "Salta a cada",
	"Enraged when health reaches": "Fica furioso quando a vida chega a",
	"Leap speed": "Velocidade do salto",
	"Enraged: speed": "Furioso: velocidade",
	"Enraged: swings every": "Furioso: bate a cada",
	"Enraged: leaps every": "Furioso: salta a cada",
	"How many come with him": "Quantos vêm com ele",
	"Extra per reinforcement": "Quantos a mais a cada reforço",
	"Faster each reinforcement": "Mais rápidos a cada reforço",
	"Maximum speed": "Velocidade máxima",
	"Stronger each reinforcement": "Mais fortes a cada reforço",
	"More health each reinforcement": "Mais vida a cada reforço",
	"Grenade chance": "Chance de vir granada",
	"Music": "Música",
	"Wind": "Vento",
	"Shot": "Tiro",
	"Shot hitting": "Tiro acertando",
	"Enemy dying": "Inimigo morrendo",
	"Player taking damage": "Jogador levando dano",
	"Level up": "Subir de nível",
	"Grenade explosion": "Explosão da granada",
	"Arriving": "Chegando",
	"Leaping": "Saltando",
	"Axe": "Machado",
	"Getting enraged": "Ficando furioso",
	"Dying": "Morrendo",
}

func _ready() -> void:
	var t := Translation.new()
	t.locale = "pt_BR"
	for key in PT:
		t.add_message(key, PT[key])
	TranslationServer.add_translation(t)
	var cfg := ConfigFile.new()
	var saved := "en"
	if cfg.load(SETTINGS) == OK:
		saved = str(cfg.get_value("language", "locale", "en"))
	TranslationServer.set_locale("pt_BR" if saved == "pt_BR" else "en")

func is_pt() -> bool:
	return TranslationServer.get_locale().begins_with("pt")

func toggle() -> void:
	var locale := "en" if is_pt() else "pt_BR"
	TranslationServer.set_locale(locale)
	var cfg := ConfigFile.new()
	cfg.set_value("language", "locale", locale)
	cfg.save(SETTINGS)

## Vírgula nas casas decimais em português, ponto em inglês.
func decimal(text: String) -> String:
	return text.replace(".", ",") if is_pt() else text
