extends Node
## Autoload `Balance`: todos os números de dificuldade e volumes num lugar só. A tela de configurações que
## deixava o jogador mudar estes números saiu em 28/12 (usuário); ajustes salvos por ela são ignorados.

const WAVES := 10   # a última é a do Anúbis

## chave: valor (3 valores = por faixa de nível do jogador)
const VALUES := {
	"hp":             100,   # Vida
	"speed":          200,   # Velocidade (/s)
	"bullet_dmg":     1,   # Dano do tiro
	"resistance":     0,   # Proteção contra dano
	"fire_rate":      0.25,   # Tempo entre tiros (s)
	"regen_hp":       5,   # Cura: quanto recupera
	"regen_rate":     8.0,   # Cura: a cada (s)
	"min_damage":     20,   # Dano que passa da proteção (%)
	"xp_kill":        10,   # Experiência por inimigo
	"xp_first":       60,   # Experiência para o nível 2
	"xp_growth":      25,   # Cada nível pede mais (%)

	"start_level":    1,   # Nível do jogador

	"up_speed":       [10, 12, 15],   # Velocidade
	"up_force":       [1, 2, 3],   # Força (dano do tiro)
	"up_res":         [6, 8, 11],   # Resistência (proteção)
	"up_res_hp":      [15, 20, 25],   # Resistência (vida extra)
	"up_fire":        [9, 10, 12],   # Rajada (atira mais rápido) (%)
	"up_regen":       [3, 4, 5],   # Regeneração (cura extra)
	"up_regen_cut":   [15, 18, 20],   # Regeneração (cura mais rápido) (%)
	"auto_hp":        10,   # Vida
	"auto_speed":     2,   # Velocidade
	"auto_regen":     1,   # Cura

	"mob_count":      16,   # Quantos na primeira horda
	"mob_step":       16,   # Quantos a mais a cada horda
	"mob_max":        160,   # Máximo em uma horda
	"mob_speed":      59,   # Velocidade no começo (/s)
	"mob_speed_up":   17,   # Mais rápidos a cada horda (%)
	"mob_dmg":        13,   # Dano no começo
	"mob_dmg_up":     18,   # Mais fortes a cada horda (%)
	"mob_hp":         4,   # Vida no começo
	"mob_hp_up":      27,   # Mais vida a cada horda (%)
	"grenades":       2,   # Granadas por partida (até)

	"boss_hp":        2500,   # Vida
	"boss_dmg":       110,   # Dano
	"boss_speed":     135,   # Velocidade (/s)
	"boss_attack":    1.2,   # Bate com o machado a cada (s)
	"boss_charge":    3.5,   # Salta a cada (s)
	"rage_at":        40,   # Fica furioso quando a vida chega a (%)
	"boss_jump":      720,   # Velocidade do salto (/s)
	"rage_speed":     215,   # Furioso: velocidade (/s)
	"rage_attack":    0.8,   # Furioso: bate a cada (s)
	"rage_charge":    1.8,   # Furioso: salta a cada (s)
	"esc_count":      35,   # Quantos vêm com ele
	"esc_step":       10,   # Quantos a mais a cada reforço
	"esc_speed":      180,   # Velocidade (/s)
	"esc_speed_up":   5,   # Mais rápidos a cada reforço (%)
	"esc_speed_max":  220,   # Velocidade máxima (/s)
	"esc_dmg":        48,   # Dano
	"esc_dmg_up":     15,   # Mais fortes a cada reforço (%)
	"esc_hp":         26,   # Vida
	"esc_hp_up":      25,   # Mais vida a cada reforço (%)
	"esc_grenade":    60,   # Chance de vir granada (%)

	## volume real de cada som em dB, usado por `Sfx`
	"snd_music":      -14.0,   # Música (dB)
	"snd_wind":       -19.0,   # Vento (dB)
	"snd_shoot":      -19.0,   # Tiro (dB)
	"snd_hit":        -12.0,   # Tiro acertando (dB)
	"snd_die":        -11.0,   # Inimigo morrendo (dB)
	"snd_hurt":       -5.5,   # Jogador levando dano (dB)
	"snd_level":      -9.0,   # Subir de nível (dB)
	"snd_bomb":       -4.0,   # Explosão da granada (dB)
	"snd_boss_in":    -8.0,   # Chegando (dB)
	"snd_boss_jump":  -8.0,   # Saltando (dB)
	"snd_boss_axe":   -13.0,   # Machado (dB)
	"snd_boss_rage":  -7.0,   # Ficando furioso (dB)
	"snd_boss_die":   -3.5,   # Morrendo (dB)
}

func f(key: String, tier := 0) -> float:
	var v = VALUES[key]
	return float(v[tier]) if v is Array else float(v)

func i(key: String, tier := 0) -> int:
	return roundi(f(key, tier))

## Porcentagem como fração (20 → 0,2).
func pct(key: String, tier := 0) -> float:
	return f(key, tier) / 100.0

# --- Contas das hordas 1 a 9 ---

func wave_count(wave: int) -> int:
	return mini(i("mob_count") + i("mob_step") * (wave - 1), i("mob_max"))

func wave_speed(wave: int) -> float:
	return f("mob_speed") * pow(1.0 + pct("mob_speed_up"), wave - 1)

func wave_damage(wave: int) -> float:
	return f("mob_dmg") * pow(1.0 + pct("mob_dmg_up"), wave - 1)

func wave_hp(wave: int) -> float:
	return f("mob_hp") * pow(1.0 + pct("mob_hp_up"), wave - 1)
