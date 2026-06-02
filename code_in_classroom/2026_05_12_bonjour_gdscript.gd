extends Node

## Référence vers le script de l’écran.
## "Lite" signifie une version allégée avec moins d’options.
## "Facade" signifie un script qui simplifie le code complexe caché derrière.
@export var screen:SSD1306NodeFacadeLite


## Nombre de fois que l’écran doit clignoter si demandé.
@export var blink_count:int = 3
## Temps entre chaque changement d’état pendant le clignotement.
@export var blink_time:float = 0.3


## Création d’un tableau vide contenant des valeurs booléennes (true / false).
var array : Array[bool] =[]

## Demande de dessiner l’écran avec le contenu actuel du tableau.
func draw():
	## Demande au script de l’écran de dessiner avec le tableau 1D construit.
	screen.set_value_with_1d_array_and_draw(array)

## Attend un certain nombre de secondes (à utiliser avec await).
## Exemple :
## `await wait_for_second(0.01)`
func wait_for_second(second:float):
	## await = attend avant de continuer
	## get_tree() = récupère l’arbre de scène (hiérarchie des nœuds)
	## create_timer(second) = crée un timer de "second" secondes
	## timeout = le code continue une fois le timer terminé
	## Quand le timeout est terminé, le code reprend après le await.
	## Très pratique 😉
	await get_tree().create_timer(second).timeout

## Appelé automatiquement au démarrage du jeu.
func _ready() -> void:
	
	## Attend un peu pour laisser les autres scripts de la scène s’initialiser.
	await get_tree().create_timer(0.1).timeout

	## 128 x 64 = 8192 pixels
	## Redimensionnons le tableau pour contenir tous les pixels.
	array.resize(8192)

	## Dessine un écran vide.
	draw()
	
	## Allume le pixel numéro 10.
	array[10] = true

	## Rafraîchit l’écran pour afficher le changement.
	draw()

	# Allume les pixels de 0 à 127.
	for i in range(128):
		array[i] = true
		await wait_for_second(0.01)
		draw()

	# Allume les pixels de la première colonne.
	for i in range(64):
		array[i*128] = true
		await wait_for_second(0.01)
		draw()
		
	# Allume les pixels de la 20ème colonne.
	for i in range(64):
		array[i*128+20] = true
		await wait_for_second(0.01)
		draw()

	# Allume la ligne numéro 5.
	for i in range(128):
		array[i+128*5] = true
		await wait_for_second(0.01)
		draw()


	# Pour un nombre choisi par le designer :
	# fait clignoter l’écran en allumant puis en éteignant tous les pixels.
	for j in range(blink_count):

		# Éteint tous les pixels.
		for i in range(8192):
			array [i] = false

		draw()

		# Attend un petit moment.
		await wait_for_second(blink_time)

		# Allume tous les pixels.
		for i in range(8192):
			array [i] = true

		draw()

		# Attend un petit moment.
		await wait_for_second(blink_time)
	
	# Allumons un pixel sur deux.
	for i in range(256):
		array [i] = i % 3 == 0
		draw()
		await wait_for_second(0.01)

	
	# Allumons un pixel sur trois.
	for i in range(256, 512):
		array [i] = i % 3 == 0
		draw()
		await wait_for_second(0.01)
