extends Node
## Autoload `Lang`: idioma do jogo. O padrão é português. Os textos no código e nas cenas são em inglês
## (chaves) e o português vem de `PT`. Texto fixo em Label/Button é traduzido sozinho pelo Godot; texto montado com % passa por tr().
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
	"LANGUAGE": "IDIOMA",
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
	"Cards": "Cartas",
	"muted": "mudo",
	"Speed": "Velocidade",
}

func _ready() -> void:
	var t := Translation.new()
	t.locale = "pt_BR"
	for key in PT:
		t.add_message(key, PT[key])
	TranslationServer.add_translation(t)
	var cfg := ConfigFile.new()
	var saved := "pt_BR"
	if cfg.load(SETTINGS) == OK:
		saved = str(cfg.get_value("language", "locale", "pt_BR"))
	TranslationServer.set_locale("pt_BR" if saved != "en" else "en")

func is_pt() -> bool:
	return TranslationServer.get_locale().begins_with("pt")

func set_pt(pt: bool) -> void:
	var locale := "pt_BR" if pt else "en"
	TranslationServer.set_locale(locale)
	var cfg := ConfigFile.new()
	cfg.set_value("language", "locale", locale)
	cfg.save(SETTINGS)

## Vírgula nas casas decimais em português, ponto em inglês.
func decimal(text: String) -> String:
	return text.replace(".", ",") if is_pt() else text
