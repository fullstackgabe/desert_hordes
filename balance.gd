extends Node
## Autoload `Balance`: todos os números de dificuldade num lugar só, ajustáveis na tela de configurações
## (`settings_screen.gd`, pedido do usuário 15/12). Guarda em user://balance.cfg só o que foi mudado, então
## trocar um padrão aqui vale para quem não mexeu nele.

const PATH := "user://balance.cfg"
const WAVES := 10   # a última é a do Anúbis

## chave: [nome na tela, padrão (3 valores = por faixa de nível), mínimo, máximo, passo, unidade]
const SPEC := {
	"hp":            ["Health", 100, 10, 2000, 10, ""],
	"speed":         ["Speed", 200, 50, 600, 5, "/s"],
	"bullet_dmg":    ["Shot damage", 1, 1, 100, 1, ""],
	"resistance":    ["Damage protection", 0, 0, 200, 1, ""],
	"fire_rate":     ["Time between shots", 0.25, 0.05, 2.0, 0.01, "s"],
	"regen_hp":      ["Healing: amount", 5, 0, 200, 1, ""],
	"regen_rate":    ["Healing: every", 8.0, 0.5, 60.0, 0.5, "s"],
	"min_damage":    ["Damage that gets through", 20, 0, 100, 5, "%"],
	"xp_kill":       ["Experience per enemy", 10, 1, 500, 1, ""],
	"xp_first":      ["Experience for level 2", 60, 10, 2000, 10, ""],
	"xp_growth":     ["Each level needs more", 25, 0, 200, 5, "%"],

	"start_level":   ["Player level", 1, 1, 30, 1, ""],

	"up_speed":      ["Speed", [10, 12, 15], 0, 200, 1, ""],
	"up_force":      ["Power (shot damage)", [1, 2, 3], 0, 100, 1, ""],
	"up_res":        ["Resistance (protection)", [6, 8, 11], 0, 200, 1, ""],
	"up_res_hp":     ["Resistance (extra health)", [15, 20, 25], 0, 500, 5, ""],
	"up_fire":       ["Rapid Fire (shoots faster)", [9, 10, 12], 0, 80, 1, "%"],
	"up_regen":      ["Regeneration (extra healing)", [3, 4, 5], 0, 100, 1, ""],
	"up_regen_cut":  ["Regeneration (heals faster)", [15, 18, 20], 0, 80, 1, "%"],
	"auto_hp":       ["Health", 10, 0, 200, 1, ""],
	"auto_speed":    ["Speed", 2, 0, 50, 1, ""],
	"auto_regen":    ["Healing", 1, 0, 50, 1, ""],

	"mob_count":     ["Enemies in the first horde", 16, 1, 300, 1, ""],
	"mob_step":      ["Extra enemies per horde", 16, 0, 100, 1, ""],
	"mob_max":       ["Maximum in a horde", 160, 1, 500, 10, ""],
	"mob_speed":     ["Starting speed", 59, 10, 400, 1, "/s"],
	"mob_speed_up":  ["Faster each horde", 17, 0, 100, 1, "%"],
	"mob_dmg":       ["Starting damage", 13, 0, 500, 1, ""],
	"mob_dmg_up":    ["Stronger each horde", 18, 0, 100, 1, "%"],
	"mob_hp":        ["Starting health", 4, 1, 500, 1, ""],
	"mob_hp_up":     ["More health each horde", 27, 0, 100, 1, "%"],
	"grenades":      ["Grenades per game (up to)", 2, 0, 8, 1, ""],

	"boss_hp":       ["Health", 2500, 100, 50000, 100, ""],
	"boss_dmg":      ["Damage", 110, 0, 1000, 5, ""],
	"boss_speed":    ["Speed", 135, 20, 500, 5, "/s"],
	"boss_attack":   ["Swings the axe every", 1.2, 1.0, 10.0, 0.1, "s"],
	"boss_charge":   ["Leaps every", 3.5, 0.5, 30.0, 0.5, "s"],
	"rage_at":       ["Enraged when health reaches", 40, 0, 100, 5, "%"],
	"boss_jump":     ["Leap speed", 720, 100, 2000, 10, "/s"],
	"rage_speed":    ["Enraged: speed", 215, 20, 600, 5, "/s"],
	"rage_attack":   ["Enraged: swings every", 0.8, 0.5, 10.0, 0.1, "s"],
	"rage_charge":   ["Enraged: leaps every", 1.8, 0.5, 30.0, 0.1, "s"],
	"esc_count":     ["How many come with him", 35, 1, 300, 1, ""],
	"esc_step":      ["Extra per reinforcement", 10, 0, 100, 1, ""],
	"esc_speed":     ["Speed", 180, 10, 400, 5, "/s"],
	"esc_speed_up":  ["Faster each reinforcement", 5, 0, 100, 1, "%"],
	"esc_speed_max": ["Maximum speed", 220, 10, 600, 5, "/s"],
	"esc_dmg":       ["Damage", 48, 0, 500, 1, ""],
	"esc_dmg_up":    ["Stronger each reinforcement", 15, 0, 100, 1, "%"],
	"esc_hp":        ["Health", 26, 1, 500, 1, ""],
	"esc_hp_up":     ["More health each reinforcement", 25, 0, 100, 1, "%"],
	"esc_grenade":   ["Grenade chance", 60, 0, 100, 5, "%"],

	## volume real de cada som em dB, usado por `Sfx`; no mínimo fica mudo
	"snd_music":     ["Music", -14.0, -40.0, 12.0, 0.5, "dB"],
	"snd_wind":      ["Wind", -19.0, -40.0, 12.0, 0.5, "dB"],
	"snd_shoot":     ["Shot", -19.0, -40.0, 12.0, 0.5, "dB"],
	"snd_hit":       ["Shot hitting", -12.0, -40.0, 12.0, 0.5, "dB"],
	"snd_die":       ["Enemy dying", -11.0, -40.0, 12.0, 0.5, "dB"],
	"snd_hurt":      ["Player taking damage", -5.5, -40.0, 12.0, 0.5, "dB"],
	"snd_level":     ["Level up", -9.0, -40.0, 12.0, 0.5, "dB"],
	"snd_bomb":      ["Grenade explosion", -4.0, -40.0, 12.0, 0.5, "dB"],
	"snd_boss_in":   ["Arriving", -8.0, -40.0, 12.0, 0.5, "dB"],
	"snd_boss_jump": ["Leaping", -8.0, -40.0, 12.0, 0.5, "dB"],
	"snd_boss_axe":  ["Axe", -13.0, -40.0, 12.0, 0.5, "dB"],
	"snd_boss_rage": ["Getting enraged", -7.0, -40.0, 12.0, 0.5, "dB"],
	"snd_boss_die":  ["Dying", -3.5, -40.0, 12.0, 0.5, "dB"],
}

var _changed := {}   # "chave:faixa" -> valor diferente do padrão

func _ready() -> void:
	load_file()

func tiers(key: String) -> int:
	return SPEC[key][1].size() if SPEC[key][1] is Array else 1

func default_of(key: String, tier := 0) -> float:
	var d = SPEC[key][1]
	return float(d[tier]) if d is Array else float(d)

func f(key: String, tier := 0) -> float:
	return _changed.get("%s:%d" % [key, tier], default_of(key, tier))

func i(key: String, tier := 0) -> int:
	return roundi(f(key, tier))

## Porcentagem como fração (20 → 0,2).
func pct(key: String, tier := 0) -> float:
	return f(key, tier) / 100.0

func put(key: String, tier: int, value: float) -> void:
	var s: Array = SPEC[key]
	if not is_finite(value):
		return
	var v := clampf(snappedf(value, s[4]), s[2], s[3])
	var id := "%s:%d" % [key, tier]
	if is_equal_approx(v, default_of(key, tier)):
		_changed.erase(id)
	else:
		_changed[id] = v

func is_changed(key: String, tier := 0) -> bool:
	return _changed.has("%s:%d" % [key, tier])

func any_changed() -> bool:
	return not _changed.is_empty()

func reset_all() -> void:
	_changed.clear()
	save_file()

func save_file() -> void:
	var cfg := ConfigFile.new()
	for id in _changed:
		cfg.set_value("balance", id.replace(":", "/"), _changed[id])
	cfg.save(PATH)

func load_file() -> void:
	_changed.clear()
	var cfg := ConfigFile.new()
	if cfg.load(PATH) != OK or not cfg.has_section("balance"):
		return
	for id in cfg.get_section_keys("balance"):
		var part: PackedStringArray = id.split("/")
		var value = cfg.get_value("balance", id)
		if part.size() == 2 and SPEC.has(part[0]) and int(part[1]) < tiers(part[0]) and (value is float or value is int):
			put(part[0], int(part[1]), value)

# --- Contas das hordas 1 a 9 (usadas pelo jogo e pela prévia da tela) ---

func wave_count(wave: int) -> int:
	return mini(i("mob_count") + i("mob_step") * (wave - 1), i("mob_max"))

func wave_speed(wave: int) -> float:
	return f("mob_speed") * pow(1.0 + pct("mob_speed_up"), wave - 1)

func wave_damage(wave: int) -> float:
	return f("mob_dmg") * pow(1.0 + pct("mob_dmg_up"), wave - 1)

func wave_hp(wave: int) -> float:
	return f("mob_hp") * pow(1.0 + pct("mob_hp_up"), wave - 1)
