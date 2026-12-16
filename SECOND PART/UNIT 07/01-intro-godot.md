# Introducción a Godot

## Descarga y puesta en marcha

- [**Documentación oficial**](https://docs.godotengine.org/en/stable/about/introduction.html#before-you-start).

## Paseo por la interfaz

- [**Interfaz de Godot**](https://docs.godotengine.org/en/stable/getting_started/introduction/first_look_at_the_editor.html#the-project-manager).
- [**Mejores prácticas recomendadas por los desarrolladores**](https://docs.godotengine.org/en/stable/tutorials/best_practices/introduction_best_practices.html).

## Primer proyecto

Creación de un juego plataformas sobre un fondo pre-dibujado, sin tocar una línea de código.

**Recomendación:** Usar siempre un nodo neutral, main, como punto de entrada al juego. No es requisito, pero sí es una de las prácticas recomendadas por los desarrolladores. En el nodo main se gestiona el estado del juego. Al nodo main se le añaden como hijos el escenario, los npcs, el personaje, etc. De esta forma, el nodo main podrá cambiar más adelante de nivel con facilidad y manteniendo la continuidad sin sobre cargar el *autoload*.

### Creación de un CharacterBody

### División en múltiples escenas

Cada escena independiente, para evitar acoplamiento en la medida de lo posible.

### Organización de un proyecto

## Tipos de Bodies y Collision Shapes

## GDScript básico

Introducción a GDScript y mejora del juego anterior.

### Herencia y composición

### Exportar variables

### Referencias a los nodos del proyecto

### Técnicas para un buen plataformas

#### Coyote Time

#### Sensación de peso

## Animación de Sprites (Básica)

> **ACTIVIDAD:** Crea una escena jugable con un sprite animado, que pueda saltar y moverse por un escenario creado con las herramientas vistas.



