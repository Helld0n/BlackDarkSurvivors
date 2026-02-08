#upgrade_dd.gd

extends Node

const ICON_PATH = "res://Textures/Items/Upgrades/"
const WEAPON_PATH = "res://Textures/Items/Weapons/"
const UPGRADES = {
	"thorhammer1": {
		"icon": WEAPON_PATH + "thorhammer_1.png",
		"displayname": "Молот Тора",
		"details": "Бросает молот, который пронзит врагов и вернется к вам",
		"level": 1,
		"displaylevel": "[color=#FFFF0D]New![/color]",
		"prerequisite": [],
		"type": "weapon",
	},
	"thorhammer2": {
		"icon": WEAPON_PATH + "thorhammer_1.png",
		"displayname": "Молот Тора",
		"details": "Улучшенный бросок молота. Повышен урон и скорость броска",
		"level": 2,
		"displaylevel": "Level: 2",
		"prerequisite": ["thorhammer1"],
		"type": "weapon",
	},
	"thorhammer3": {
		"icon": WEAPON_PATH + "thorhammer_1.png",
		"displayname": "Молот Тора",
		"details": "Легендарный молот Тора. Огромный урон и дальность атаки.",
		"level": 3,
		"displaylevel": "Level: 3",
		"prerequisite": ["thorhammer2"],
		"type": "weapon",
	},
	"thorhammer4": {
		"icon": WEAPON_PATH + "thorhammer_1.png",
		"displayname": "Молот Тора",
		"details": "Легендарный молот Тора. Массивный урон и радиус поражения",
		"level": 4,
		"displaylevel": "[color=#FFA500]MAX[/color]",
		"prerequisite": ["thorhammer3"],
		"type": "weapon",
	},
	"holylight1": {
		"icon": WEAPON_PATH + "holylight_1.png",
		"displayname": "Святой свет",
		"details": "Священная защитная аура. Наносит урон врагам в небольшом радиусе",
		"level": 1,
		"displaylevel": "[color=#FFFF0D]New![/color]",
		"prerequisite": [],
		"type": "weapon",
	},
	"holylight2": {
		"icon": WEAPON_PATH + "holylight_1.png",
		"displayname": "Святой свет",
		"details": "Увеличенный радиус. Периодически наносит урон врагам.",
		"level": 2,
		"displaylevel": "Level: 2",
		"prerequisite": ["holylight1"],
		"type": "weapon",
	},
	"holylight3": {
		"icon": WEAPON_PATH + "holylight_1.png",
		"displayname": "Святой свет",
		"details": "Ослепительный сияющий луч, очищающий от зла. Значительно увеличенный радиус действия и урон",
		"level": 3,
		"displaylevel": "Level: 3",
		"prerequisite": ["holylight2"],
		"type": "weapon",
	},
	"holylight4": {
		"icon": WEAPON_PATH + "holylight_1.png",
		"displayname": "Святой свет",
		"details": "Чистейший небесный Свет. Мгновенно уничтожает врагов в огромном радиусе.",
		"level": 4,
		"displaylevel": "[color=#FFA500]MAX[/color]",
		"prerequisite": ["holylight3"],
		"type": "weapon",
	},
	"sword1": {
		"icon": WEAPON_PATH + "sword_1.png",
		"displayname": "Меч",
		"details": "Это меч",
		"level": 4,
		"displaylevel": "[color=#FFFF0D]New![/color]",
		"prerequisite": [],
		"type": "weapon"
	},
	"sword2": {
		"icon": WEAPON_PATH + "sword_2.png",
		"displayname": "Меч",
		"details": "Все еще меч",
		"level": 2,
		"displaylevel": "Level: 2",
		"prerequisite": ["sword1"],
		"type": "weapon"
	},
	"sword3": {
		"icon": WEAPON_PATH + "sword_3.png",
		"displayname": "Меч",
		"details": "Меч побольше",
		"level": 3,
		"displaylevel": "Level: 3",
		"prerequisite": ["sword2"],
		"type": "weapon"
	},
	"sword4": {
		"icon": WEAPON_PATH + "sword_3.png",
		"displayname": "Меч",
		"details": "Еще больше меч",
		"level": 4,
		"displaylevel": "[color=#FFA500]MAX[/color]",
		"prerequisite": ["sword3"],
		"type": "weapon"
	},
	"doom_circle1": {
		"icon": WEAPON_PATH + "doom_circle_1.png",
		"displayname": "Круговорот судьбы",
		"details": "Создает круг, наносящий урон врагам, ступившим внутрь",
		"level": 1,
		"displaylevel": "[color=#FFFF0D]New![/color]",
		"prerequisite": [],
		"type": "weapon"
	},
	"doom_circle2": {
		"icon": WEAPON_PATH + "doom_circle_1.png",
		"displayname": "Круговорот судьбы",
		"details": "Повышает урон и радиус действия",
		"level": 2,
		"displaylevel": "Level: 2",
		"prerequisite": ["doom_circle1"],
		"type": "weapon"
	},
	"doom_circle3": {
		"icon": WEAPON_PATH + "doom_circle_1.png",
		"displayname": "Круговорот судьбы",
		"details": "Уменьшает время перезарядки и увеличивает длительность эффекта",
		"level": 3,
		"displaylevel": "Level: ",
		"prerequisite": ["doom_circle2"],
		"type": "weapon"
	},
	"doom_circle4": {
		"icon": WEAPON_PATH + "doom_circle_1.png",
		"displayname": "Круговорот судьбы",
		"details": "Создает дополнительный круг и повышает все характеристики",
		"level": 4,
		"displaylevel": "[color=#FFA500]MAX[/color]",
		"prerequisite": ["doom_circle3"],
		"type": "weapon"
	},
	"suriken1": {
		"icon": WEAPON_PATH + "suriken_1.png",
		"displayname": "Сюрикен",
		"details": "Бросает сюрикен на высокой скорости в случайном направлении.",
		"level": 1,
		"displaylevel": "[color=#FFFF0D]New![/color]",
		"prerequisite": [],
		"type": "weapon"
	},
	"suriken2": {
		"icon": WEAPON_PATH + "suriken_2.png",
		"displayname": "Сюрикен",
		"details": "Увеличивает размер сюрикена и скорость атаки",
		"level": 2,
		"displaylevel": "Level: 2",
		"prerequisite": ["suriken1"],
		"type": "weapon"
	},
	"suriken3": {
		"icon": WEAPON_PATH + "suriken_3.png",
		"displayname": "Сюрикен",
		"details": "Увеличены размер сюрикена и скорость атаки",
		"level": 3,
		"displaylevel": "Level: 3",
		"prerequisite": ["suriken2"],
		"type": "weapon"
	},
	"suriken4": {
		"icon": WEAPON_PATH + "suriken_3.png",
		"displayname": "Сюрикен",
		"details": "Увеличение размера сюрикенов и скорости атаки",
		"level": 4,
		"displaylevel": "[color=#FFA500]MAX[/color]",
		"prerequisite": ["suriken3"],
		"type": "weapon"
	},
	"fireball1": {
		"icon": WEAPON_PATH + "fireball.png",
		"displayname": "Огненный шар",
		"details": "Бросает огненный шар в случайное место вокруг игрока, который пробивает врагов",
		"level": 1,
		"displaylevel": "[color=#FFFF0D]New![/color]",
		"prerequisite": [],
		"type": "weapon"
	},
	"fireball2": {
		"icon": WEAPON_PATH + "fireball.png",
		"displayname": "Огненный шар",
		"details": "Дополнительная атака для огненного шара",
		"level": 2,
		"displaylevel": "Level: 2",
		"prerequisite": ["fireball1"],
		"type": "weapon"
	},
	"fireball3": {
		"icon": WEAPON_PATH + "fireball.png",
		"displayname": "Огненный шар",
		"details": "Дополнительная атака для огненного шара",
		"level": 3,
		"displaylevel": "Level: 3",
		"prerequisite": ["fireball2"],
		"type": "weapon"
	},
	"fireball4": {
		"icon": WEAPON_PATH + "fireball.png",
		"displayname": "Огненный шар",
		"details": "Дополнительная атака для огненного шара",
		"level": 4,
		"displaylevel": "[color=#FFA500]MAX[/color]",
		"prerequisite": ["fireball3"],
		"type": "weapon"
	},
	"icespear1": {
		"icon": WEAPON_PATH + "ice_spear.png",
		"displayname": "Ледяное копье",
		"details": "Ледяное копьё метается в случайного врага.",
		"level": 1,
		"displaylevel": "[color=#FFFF0D]New![/color]",
		"prerequisite": [],
		"type": "weapon"
	},
	"icespear2": {
		"icon": WEAPON_PATH + "ice_spear.png",
		"displayname": "Ледяное копье",
		"details": "Метается дополнительное ледяное копье",
		"level": 2,
		"displaylevel": "Level: 2",
		"prerequisite": ["icespear1"],
		"type": "weapon"
	},
	"icespear3": {
		"icon": WEAPON_PATH + "ice_spear.png",
		"displayname": "Ледяное копье",
		"details": "Теперь ледяные копья проходят сквозь ещё одного врага и наносят дополнительно +3 урона",
		"level": 3,
		"displaylevel": "Level: 3",
		"prerequisite": ["icespear2"],
		"type": "weapon"
	},
	"icespear4": {
		"icon": WEAPON_PATH + "ice_spear.png",
		"displayname": "Ледяное копье",
		"details": "Метаются дополнительные два ледяных копья",
		"level": 4,
		"displaylevel": "[color=#FFA500]MAX[/color]",
		"prerequisite": ["icespear3"],
		"type": "weapon"
	},
	"javelin1": {
		"icon": WEAPON_PATH + "javelin_3_new_attack.png",
		"displayname": "Метательное копье",
		"details": "Волшебное копьё будет следовать за вами, атакуя врагов по прямой линии",
		"level": 1,
		"displaylevel": "[color=#FFFF0D]New![/color]",
		"prerequisite": [],
		"type": "weapon"
	},
	"javelin2": {
		"icon": WEAPON_PATH + "javelin_3_new_attack.png",
		"displayname": "Метательное копье",
		"details": "Теперь копьё будет поражать дополнительного врага при каждой атаке",
		"level": 2,
		"displaylevel": "Level: 2",
		"prerequisite": ["javelin1"],
		"type": "weapon"
	},
	"javelin3": {
		"icon": WEAPON_PATH + "javelin_3_new_attack.png",
		"displayname": "Метательное копье",
		"details": "Теперь копьё будет поражать дополнительного врага при каждой атаке",
		"level": 3,
		"displaylevel": "Level: 3",
		"prerequisite": ["javelin2"],
		"type": "weapon"
	},
	"javelin4": {
		"icon": WEAPON_PATH + "javelin_3_new_attack.png",
		"displayname": "Метательное копье",
		"details": "Теперь копьё наносит на +5 единиц больше урона за атаку и отбрасывает врагов на 20% сильнее",
		"level": 4,
		"displaylevel": "[color=#FFA500]MAX[/color]",
		"prerequisite": ["javelin3"],
		"type": "weapon"
	},
	"tornado1": {
		"icon": WEAPON_PATH + "tornado.png",
		"displayname": "Торнадо",
		"details": "Создается торнадо, который случайно направляется в сторону игрока",
		"level": 1,
		"displaylevel": "[color=#FFFF0D]New![/color]",
		"prerequisite": [],
		"type": "weapon"
	},
	"tornado2": {
		"icon": WEAPON_PATH + "tornado.png",
		"displayname": "Торнадо",
		"details": "Создается дополнительный торнадо",
		"level": 2,
		"displaylevel": "Level: 2",
		"prerequisite": ["tornado1"],
		"type": "weapon"
	},
	"tornado3": {
		"icon": WEAPON_PATH + "tornado.png",
		"displayname": "Торнадо",
		"details": "Время восстановления способности Торнадо сокращено на 0,5 секунды",
		"level": 3,
		"displaylevel": "Level: 3",
		"prerequisite": ["tornado2"],
		"type": "weapon"
	},
	"tornado4": {
		"icon": WEAPON_PATH + "tornado.png",
		"displayname": "Торнадо",
		"details": "Создается дополнительный торнадо, а сила отбрасывания увеличивается на 25%",
		"level": 4,
		"displaylevel": "[color=#FFA500]MAX[/color]",
		"prerequisite": ["tornado3"],
		"type": "weapon"
	},
	"armor1": {
		"icon": ICON_PATH + "helmet_1.png",
		"displayname": "Броня",
		"details": "Уменьшает наносимый урон на 1 очко",
		"level": 1,
		"displaylevel": "[color=#FFFF0D]New![/color]",
		"prerequisite": [],
		"type": "upgrade"
	},
	"armor2": {
		"icon": ICON_PATH + "helmet_2.png",
		"displayname": "Броня",
		"details": "Дополнительное снижение получаемого урона на 1 очко",
		"level": 2,
		"displaylevel": "Level: 2",
		"prerequisite": ["armor1"],
		"type": "upgrade"
	},
	"armor3": {
		"icon": ICON_PATH + "helmet_3.png",
		"displayname": "Броня",
		"details": "Дополнительное снижение получаемого урона на 1 очко",
		"level": 3,
		"displaylevel": "[color=#FFA500]MAX[/color]",
		"prerequisite": ["armor2"],
		"type": "upgrade"
	},
	"speed1": {
		"icon": ICON_PATH + "boots_4_green.png",
		"displayname": "Скорость",
		"details": "Скорость передвижения увеличена на 50% от базовой скорости",
		"level": 1,
		"displaylevel": "[color=#FFFF0D]New![/color]",
		"prerequisite": [],
		"type": "upgrade"
	},
	"speed2": {
		"icon": ICON_PATH + "boots_4_green.png",
		"displayname": "Скорость",
		"details": "Скорость передвижения увеличена на 50% от базовой скорости",
		"level": 2,
		"displaylevel": "Level: 2",
		"prerequisite": ["speed1"],
		"type": "upgrade"
	},
	"speed3": {
		"icon": ICON_PATH + "boots_4_green.png",
		"displayname": "Скорость",
		"details": "Скорость передвижения дополнительно увеличена на 50% от базовой скорости",
		"level": 3,
		"displaylevel": "Level: 3",
		"prerequisite": ["speed2"],
		"type": "upgrade"
	},
	"speed4": {
		"icon": ICON_PATH + "boots_4_green.png",
		"displayname": "Скорость",
		"details": "Скорость передвижения дополнительно увеличена на 50% от базовой скорости",
		"level": 4,
		"displaylevel": "[color=#FFA500]MAX[/color]",
		"prerequisite": ["speed3"],
		"type": "upgrade"
	},
	"tome1": {
		"icon": ICON_PATH + "thick_new.png",
		"displayname": "Том",
		"details": "Увеличивает размер заклинаний дополнительно на 10% от их базового размера",
		"level": 1,
		"displaylevel": "[color=#FFFF0D]New![/color]",
		"prerequisite": [],
		"type": "upgrade"
	},
	"tome2": {
		"icon": ICON_PATH + "thick_new.png",
		"displayname": "Том",
		"details": "Увеличивает размер заклинаний дополнительно на 10% от их исходного размера",
		"level": 2,
		"displaylevel": "Level: 2",
		"prerequisite": ["tome1"],
		"type": "upgrade"
	},
	"tome3": {
		"icon": ICON_PATH + "thick_new.png",
		"displayname": "Том",
		"details": "Увеличивает размер заклинаний ещё на дополнительные 10% от их первоначального размера",
		"level": 3,
		"displaylevel": "Level: 3",
		"prerequisite": ["tome2"],
		"type": "upgrade"
	},
	"tome4": {
		"icon": ICON_PATH + "thick_new.png",
		"displayname": "Том",
		"details": "Увеличивает размер заклинаний ещё на дополнительные 10% от их первоначального размера",
		"level": 4,
		"displaylevel": "[color=#FFA500]MAX[/color]",
		"prerequisite": ["tome3"],
		"type": "upgrade"
	},
	"scroll1": {
		"icon": ICON_PATH + "scroll_old.png",
		"displayname": "Свиток",
		"details": "Уменьшает время перезарядки заклинаний дополнительно на 5% от их базового значения",
		"level": 1,
		"displaylevel": "[color=#FFFF0D]New![/color]",
		"prerequisite": [],
		"type": "upgrade"
	},
	"scroll2": {
		"icon": ICON_PATH + "scroll_old.png",
		"displayname": "Свиток",
		"details": "Уменьшает время перезарядки заклинаний дополнительно на 5% от их базового значения",
		"level": 2,
		"displaylevel": "Level: 2",
		"prerequisite": ["scroll1"],
		"type": "upgrade"
	},
	"scroll3": {
		"icon": ICON_PATH + "scroll_old.png",
		"displayname": "Свиток",
		"details": "Уменьшает время перезарядки заклинаний дополнительно на 5% от их базового значения",
		"level": 3,
		"displaylevel": "Level: 3",
		"prerequisite": ["scroll2"],
		"type": "upgrade"
	},
	"scroll4": {
		"icon": ICON_PATH + "scroll_old.png",
		"displayname": "Свиток",
		"details": "Уменьшает время перезарядки заклинаний дополнительно на 5% от их базового значения",
		"level": 4,
		"displaylevel": "[color=#FFA500]MAX[/color]",
		"prerequisite": ["scroll3"],
		"type": "upgrade"
	},
	"ring1": {
		"icon": ICON_PATH + "urand_mage.png",
		"displayname": "Кольцо",
		"details": "Теперь ваши заклинания создают ещё одну дополнительную атаку",
		"level": 1,
		"displaylevel": "[color=#FFFF0D]New![/color]",
		"prerequisite": [],
		"type": "upgrade"
	},
	"ring2": {
		"icon": ICON_PATH + "urand_mage.png",
		"displayname": "Кольцо",
		"details": "Теперь ваши заклинания создают ещё одну дополнительную атаку",
		"level": 2,
		"displaylevel": "[color=#FFA500]MAX[/color]",
		"prerequisite": ["ring1"],
		"type": "upgrade"
	},
	"food": {
		"icon": ICON_PATH + "chunk.png",
		"displayname": "Еда",
		"details": "Восстанавливает вам 20 единиц здоровья",
		"level": 1,
		"displaylevel": "N/A",
		"prerequisite": [],
		"type": "item"
	},
	"magnet_ring1": {
		"icon": ICON_PATH + "magnet_ring.png",
		"displayname": "Кольцо-магнит",
		"details": "Увеличивает радиус сбора драгоценных камней на 10%",
		"level": 1,
		"displaylevel": "N/A",
		"prerequisite": [],
		"type": "upgrade"
	},
	"shield1": {
		"icon": WEAPON_PATH + "shield_01.png",
		"displayname": "Щит",
		"details": "Создает 4 щита, вращающихся вокруг вас и наносящих урон врагам",
		"level": 1,
		"displaylevel": "[color=#FFFF0D]New![/color]",
		"prerequisite": [],
		"type": "weapon"
	},
	"shield2": {
		"icon": WEAPON_PATH + "shield_01.png",
		"displayname": "Щит",
		"details": "Добавляет ещё один щит и увеличивает наносимый урон",
		"level": 2,
		"displaylevel": "Level: 2",
		"prerequisite": ["shield1"],
		"type": "weapon"
	},
	"shield3": {
		"icon": WEAPON_PATH + "shield_02.png",
		"displayname": "Щит",
		"details": "Увеличивает скорость щитов и силу отбрасывания врагов",
		"level": 3,
		"displaylevel": "Level: 3",
		"prerequisite": ["shield2"],
		"type": "weapon"
	},
	"shield4": {
		"icon": WEAPON_PATH + "shield_02.png",
		"displayname": "Щит",
		"details": "Добавляет ещё один щит и увеличивает размеры всех щитов",
		"level": 4,
		"displaylevel": "[color=#FFA500]MAX[/color]",
		"prerequisite": ["shield3"],
		"type": "weapon"
	},
	"low_boots1": {
		"icon": ICON_PATH + "low_boots.png",
		"displayname": "Сапоги",
		"details": "Увеличивает вашу скорость передвижения и позволяет проходить сквозь врагов каждые 6 секунд",
		"level": 1,
		"displaylevel": "[color=#FFFF0D]New![/color]",
		"prerequisite": [],
		"type": "upgrade"
	},
	"low_boots2": {
		"icon": ICON_PATH + "low_boots.png",
		"displayname": "Сапоги",
		"details": "Увеличивает вашу скорость передвижения и позволяет проходить сквозь врагов каждые 5 секунд",
		"level": 2,
		"displaylevel": "Level: 2",
		"prerequisite": ["shield1"],
		"type": "upgrade"
	},
	"low_boots3": {
		"icon": ICON_PATH + "low_boots.png",
		"displayname": "Сапоги",
		"details": "Увеличивает вашу скорость передвижения и позволяет проходить сквозь врагов каждые 4 секунды",
		"level": 3,
		"displaylevel": "[color=#FFA500]MAX[/color]",
		"prerequisite": ["low_boots2"],
		"type": "upgrade"
	},
	"glove_increase_damage1": {
		"icon": ICON_PATH + "glove_01.png",
		"displayname": "Перчатка силы",
		"details": "Увеличивает ваш урон на 10%",
		"level": 1,
		"displaylevel": "[color=#FFFF0D]New![/color]",
		"prerequisite": [],
		"type": "upgrade"
	},
	"glove_increase_damage2": {
		"icon": ICON_PATH + "glove_01.png",
		"displayname": "Перчатка силы",
		"details": "Увеличивает ваш урон на 10%",
		"level": 2,
		"displaylevel": "Level: 2",
		"prerequisite": ["glove_increase_damage2"],
		"type": "upgrade"
	},
	"glove_increase_damage3": {
		"icon": ICON_PATH + "glove_02.png",
		"displayname": "Перчатка силы",
		"details": "Увеличивает ваш урон на 20% и повысил броню на 2 пункта",
		"level": 3,
		"displaylevel": "[color=#FFA500]MAX/color",
		"prerequisite": ["glove_increase_damage2"],
		"type": "upgrade"
	},
	"circlet1": {
		"icon": ICON_PATH + "circlet.png",
		"displayname": "Венец знаний",
		"details": "Увеличивает количество опыта, выпадающего с врагов, на 5%",
		"level": 1,
		"displaylevel": "[color=#FFFF0D]New![/color]",
		"prerequisite": [],
		"type": "upgrade"
	},
	"circlet2": {
		"icon": ICON_PATH + "circlet.png",
		"displayname": "Венец знаний",
		"details": "Увеличивает количество опыта, выпадающего с врагов, на 10%",
		"level": 2,
		"displaylevel": "[color=#FFA500]MAX[/color]",
		"prerequisite": ["circlet1"],
		"type": "upgrade"
	},
	"mages_robe1": {
		"icon": ICON_PATH + "mages_robe.png",
		"displayname": "Мантия мага",
		"details": "Мощнее заклинания, быстрее кулдауны — слабее броня, медленнее передвижение",
		"level": 1,
		"displaylevel": "[color=#FFFF0D]New![/color]",
		"prerequisite": [],
		"type": "upgrade"
	},
	"mages_robe2": {
		"icon": ICON_PATH + "mages_robe.png",
		"displayname": "Мантия мага",
		"details": "Мощнее заклинания, быстрее кулдауны — слабее броня, медленнее передвижение",
		"level": 2,
		"displaylevel": "[color=#FFA500]MAX[/color]",
		"prerequisite": ["mages_robe1"],
		"type": "upgrade"
	},
	"iron_chestplate1": {
		"icon": ICON_PATH + "iron_chestplate.png",
		"displayname": "Железный нагрудник",
		"details": "Увеличивает ваш максимальный запас здоровья на 10% и добавляет дополнительно 2 единицы брони",
		"level": 1,
		"displaylevel": "[color=#FFFF0D]New![/color]",
		"prerequisite": [],
		"type": "upgrade"
	},
	"hood1": {
		"icon": ICON_PATH + "hood_1.png",
		"displayname": "Капюшон вора",
		"details": "Атаки пробивают ещё одного дополнительного врага",
		"level": 4,
		"displaylevel": "[color=#FFFF0D]New![/color]",
		"prerequisite": [],
		"type": "upgrade"
	},
	"hood2": {
		"icon": ICON_PATH + "hood_2.png",
		"displayname": "Капюшон вора",
		"details": "Атаки проникают ещё на одного дополнительного врага",
		"level": 2,
		"displaylevel": "Level: 2",
		"prerequisite": ["hood1"],
		"type": "upgrade"
	},
	"hood3": {
		"icon": ICON_PATH + "hood_3.png",
		"displayname": "Капюшон вора",
		"details": "Увеличивает скорость атаки всех видов оружия дополнительно на 10%",
		"level": 3,
		"displaylevel": "Level: 3",
		"prerequisite": ["hood2"],
		"type": "upgrade"
	},
	"hood4": {
		"icon": ICON_PATH + "hood_4.png",
		"displayname": "Капюшон вора",
		"details": "Атаки теперь поражают на одного дополнительного врага больше и наносят на 10% больший урон после первого противника",
		"level": 4,
		"displaylevel": "[color=#FFA500]MAX[/color]",
		"prerequisite": ["hood3"],
		"type": "upgrade"
	}
}
