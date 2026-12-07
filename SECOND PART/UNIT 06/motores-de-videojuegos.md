# **Motores de videojuegos**

## **Motores accesibles al público general**

### **Godot Engine**

- **Desarrollador:** Godot Foundation / comunidad de Godot.
- **Juegos:** *Brotato*, *Cassette Beasts*, *Sonic Colors: Ultimate*

[**Godot Engine**](https://godotengine.org/es/) es el motor que vamos a trabajar en los dos últimos meses del curso. Esto se debe no a su implantación en el mercado laboral, sino a sus características técnicas. Godot Engine es un motor de videojuegos de código abierto. Además, su código es portable, es decir, no requiere instalación para funcionar. Es ligero y multiplataforma y, precisamente por eso, la opción ideal para empezar a trastear. Además es un motor completo, tiene apartado 2D y apartado 3D, un sistema de animaciones muy potente y una filosofía de diseño basada en componentes muy particular.

En Godot, todos los componentes de videojuegos son Nodos. Un nodo es similar en concepto a una clase (de hecho, se programan como tales). Los nodos tienen un comportamiento predefinido, que podemos expandir de dos maneras: Con un Script personalizado y añadiéndole nodos como hijos. Los hijos heredan las características compatibles de los padres, a no ser que se sobreescriban expresamente. Todos los nodos parten de una clase Nodo general, por lo tanto siempre hay características que se heredan. 

En Godot, un videojuego se organiza por escenas. Una escena consiste en un nodo (generalmente un nodo neutral, o un nodo 2D o un nodo 3D básico) al cual se le añaden otros nodos como componentes. Podemos transformar cualquier rama en una escena propia, lo que nos permite reutilizar el código. Además, cuando escribimos los scripts, podemos crear variables "exportables", que se pueden editar desde el editor visual, sin necesidad de entrar en el código.

### **Unreal Engine**

- **Desarrollador:** Epic Games.
- **Juegos:** *Fortnite*, *Gears of War*, *Final Fantasy VII Remake*

[**Unreal Engine**](https://www.unrealengine.com/?lang=es-ES) tiene tres versiones principales. Unreal Engine 4, 5 y 6. Unreal Engine 4 fue creado para la generación anterior de videoconsolas (PS4 y XBOX ONE), pero sigue siendo empleado por algunos estudios como Square Enix, debido a la alta personalización que han aplicado al motor. Unreal Engine 5, la versión enfocada a la generación actual (PS5, XBOX SERIES y NINTENDO SWITCH 2) es el motor de videojuegos más empleado, tanto para juegos independientes, como para juegos modestos o superproducciones. Unreal Engine 6 es la versión preparada para la próxima generación, que cambiará radicalmente la forma de trabajar al eliminar el sistema Blueprint de UE4 y UE5, y cambiarlo por VERSE, un lenguaje de programación más enfocado a trabajar con Inteligencia Artificial (actualmente en BETA).

Unreal Engine tiene un sistema de licencia, similar al de la mayoría de los motores "gratuitos" de videojuegos, en el cual el editor es gratis, pero los beneficios de los videojuegos se reservan un 5% para la compañía de Unreal Engine (Epic Games) si alcanzan cierto umbral. Si no se quiere pagar el 5%, hay que pagar una licencia (es lo que hacen los grandes estudios).

Unreal Engine dispone de dos formas de trabajar compatibles entre sí. Por un lado, se puede programar en C++. Por el otro, se puede emplear un sistema de programación visual llamado Blueprint, con plantillas que tienen código C++ encapsulado y que se pueden conectar mediante cables, lo que elimina la barrera psicológica del no-programador. Sin embargo, si creas usando Blueprints, al contrario de lo que dicen muchos "influencer", sí estás programando. No estás "codigueando", pero sí estás trabajando con la lógica de la programación, que es la mayor dificultad y lo que realmente es programar (opinión personal, pero totalmente cierta si la piensas).


### **Unity**

- **Desarrollador:** Unity Technologies.
- **Juegos:** *Hollow Knight*, *Cuphead*, *Planet of Lana*

[**Unity**](https://unity.com/es) es

### **GameMaker**

- **Desarrollador:** YoYo Games.
- **Juegos:** *Undertale*, *Hotline Miami*.

[**Gamemaker**](https://gamemaker.io/es) es

### **RPG Maker**

- **Desarrollador:** Gotcha Gotcha Games (Grupo Kadokawa).
- **Juegos:** *OMORI*, *To the Moon*.

[**RPG Maker**](https://www.rpgmakerweb.com/) es un motor de videojuegos especializado en crear RPGs en 2D al estilo de 8 bits y 16 bits, que lleva dando guerra desde que yo era adolescente (la antigüedad).

### **CryEngine**

- **Desarrollador:** Crytek.
- **Juegos:** *Crysis*, *Hunt: Showdown*, *Kingdom Come: Deliverance II*

[**CryEngine**](https://www.cryengine.com/) es


## **Motores de uso propietario**

### **RE Engine**

- **Desarrollador:** Capcom.
- **Juegos:** *Resident Evil 4 Remake*, *Devil May Cry 5*, *Onimusha: Way of the sword*

[**RE Engine**](https://www.capcom.co.jp/ir/english/data/oar/2025/re-engine.html) es

### **UBISOFT's ANVIL y Snowdrop**

- **Desarrollador:** Ubisoft.
- **Juegos:** *Assassin's Creed Valhalla*, *Rainbow Six Siege*.

[**Ubisoft's Anvil**](https://www.ubisoft.com/en-us/company/how-we-make-games/technology) es

### **Decima**

- **Desarrollador:** Guerrilla Games (Sony).
- **Juegos:** *Horizon Zero Dawn*, *Death Stranding*.

[**DECIMA**](https://www.guerrilla-games.com/decima) es

### **REDengine** (a punto de entrar en desuso)

- **Desarrollador:** CD Projekt RED.
- **Juegos:** *The Witcher 3: Wild Hunt*, *Cyberpunk 2077*.


## **Motores en desuso**

### **FOX Engine**

- **Desarrollador:** Kojima Productions / Konami.
- **Juegos:** *Metal Gear Solid V: The Phantom Pain*, *PES 2015*.

### **Luminous Engine**

- **Desarrollador:** Square Enix.
- **Juegos:** *Final Fantasy XV*, *Forspoken*.

### **UbiArt Framework**

- **Desarrollador:** Ubisoft.
- **Juegos:** *Rayman Legends*, *Child of Light*.


--- cosas de IA

### **Unity**

[**Unity**](https://unity.com/es?utm_source=chatgpt.com) es uno de los motores de videojuegos más populares del mercado y uno de los principales competidores de Unreal Engine. Su principal característica es su versatilidad: permite desarrollar videojuegos tanto en 2D como en 3D, y está especialmente extendido entre los estudios independientes y los equipos de desarrollo de tamaño medio. También se utiliza en aplicaciones de realidad virtual, realidad aumentada y simulaciones.

Unity emplea C# como lenguaje de programación principal. A diferencia de Unreal Engine, no dispone de un sistema de programación visual integrado equivalente a Blueprint de forma nativa en su flujo de trabajo tradicional, aunque existen herramientas visuales como Unity Visual Scripting. Su editor permite organizar los videojuegos mediante escenas y GameObjects. Los GameObjects son los elementos básicos de cualquier proyecto y pueden incorporar distintos componentes que determinan su comportamiento, como sistemas de físicas, renderizado, colisiones o scripts personalizados.

Una de sus mayores ventajas es su capacidad multiplataforma. Permite desarrollar un videojuego y adaptarlo a multitud de dispositivos y sistemas operativos sin tener que reconstruir todo el proyecto desde cero. Además, cuenta con una comunidad enorme, una documentación muy extensa y una tienda de recursos llamada Asset Store, donde se pueden adquirir o descargar modelos, animaciones, herramientas y otros elementos para los proyectos.

Unity también tuvo cierta polémica con su modelo de licencias en 2023, cuando anunció una tarifa basada en las instalaciones de los videojuegos. Sin embargo, esa tarifa fue cancelada en septiembre de 2024. Actualmente dispone de diferentes planes de suscripción, incluido uno gratuito con determinadas limitaciones.&#x20;

### **GameMaker**

[**GameMaker**](https://gamemaker.io/es?utm_source=chatgpt.com) es un motor de videojuegos especializado principalmente en el desarrollo de videojuegos en 2D. Es especialmente popular entre desarrolladores independientes y principiantes, ya que permite crear videojuegos completos sin necesidad de tener conocimientos avanzados de programación.

Su filosofía de trabajo se basa en los objetos, los eventos y las acciones. Los objetos representan los elementos que aparecen en el videojuego y pueden tener asociados diferentes eventos, como la creación, la colisión con otros objetos o la pulsación de una tecla. A cada evento se le asigna un comportamiento determinado, lo que permite construir la lógica del videojuego de manera bastante intuitiva.

GameMaker dispone de su propio lenguaje de programación, llamado GML (GameMaker Language), que permite desarrollar comportamientos complejos mediante código. También incorpora GML Visual, un sistema de programación visual basado en bloques que permite construir la lógica del videojuego sin escribir código directamente. Ambas modalidades son compatibles entre sí.&#x20;

Aunque no está pensado para competir con Unreal Engine o Unity en el desarrollo de grandes producciones tridimensionales, es una herramienta muy potente para videojuegos bidimensionales. Su facilidad de uso y su rapidez de desarrollo lo han convertido en uno de los motores más conocidos dentro de la escena independiente.

### **CryEngine**

[**CryEngine**](https://www.cryengine.com/?utm_source=chatgpt.com) es un motor de videojuegos desarrollado por Crytek, inicialmente creado para aprovechar las posibilidades gráficas de los ordenadores de altas prestaciones. Es especialmente conocido por su capacidad para representar entornos tridimensionales de gran calidad visual, con sistemas avanzados de iluminación, materiales, vegetación y representación de escenarios naturales.

Su principal herramienta de desarrollo es Sandbox, un editor visual que permite construir y modificar escenarios en tiempo real. Una de sus características más interesantes es que podemos observar los cambios directamente en el entorno de trabajo sin necesidad de compilar constantemente el videojuego. Esto facilita enormemente el diseño de niveles y la experimentación con los elementos del escenario.&#x20;


Al igual que Unreal Engine, CryEngine permite trabajar mediante programación en C++ y dispone de herramientas visuales para construir diferentes comportamientos y sistemas. Sin embargo, su principal atractivo sigue siendo su apartado gráfico y su capacidad para desarrollar mundos tridimensionales detallados.

Su modelo de licencia es gratuito para comenzar a desarrollar, pero aplica una regalía del 5 % sobre los ingresos brutos anuales de cada proyecto que superen los primeros 5.000 dólares.&#x20;

### **RPG Maker**

[**RPG Maker**](https://www.rpgmakerweb.com/?utm_source=chatgpt.com) es un motor de videojuegos especializado en crear RPGs en 2D al estilo de 8 bits y 16 bits, que lleva dando guerra desde que yo era adolescente (la antigüedad).

Aunque existen muchas versiones diferentes, todas comparten una misma filosofía de desarrollo: permitir que cualquier persona pueda crear un RPG sin necesidad de tener conocimientos avanzados de programación. Para ello, el motor proporciona herramientas específicas para diseñar mapas, crear personajes, configurar enemigos, establecer sistemas de combate, gestionar inventarios y construir diálogos y misiones.

Su principal característica es su sistema de eventos. En lugar de tener que programar manualmente cada interacción, podemos configurar comportamientos mediante una serie de instrucciones visuales que se ejecutan cuando sucede algo determinado. Por ejemplo, podemos crear un personaje que entregue un objeto al jugador cuando hablamos con él, una puerta que se abra al conseguir una llave o un enemigo que aparezca al entrar en una habitación. Todo ello se puede realizar desde el editor, sin escribir código.

El motor también incorpora una base de datos desde la que podemos configurar los elementos principales del RPG: personajes, clases, habilidades, armas, armaduras, objetos, enemigos y grupos de enemigos. Además, incluye sistemas de combate por turnos que podemos personalizar para adaptarlos a las necesidades de nuestro videojuego.

A lo largo de su historia han aparecido numerosas versiones, cada una con sus propias características:

- **RPG Maker 2000 y 2003:** son las versiones clásicas, especialmente conocidas por su estética de 8 y 16 bits. La versión 2003 incorporó, entre otras mejoras, un sistema de combate lateral.
- **RPG Maker XP:** introdujo RGSS, un sistema de scripting basado en Ruby que permitió modificar profundamente el funcionamiento del motor y crear sistemas personalizados.
- **RPG Maker VX y VX Ace:** evolucionaron la interfaz y las herramientas de creación. VX Ace mejoró considerablemente las posibilidades de personalización mediante RGSS3.
- **RPG Maker MV:** supuso un cambio tecnológico importante al sustituir Ruby por JavaScript. También amplió las posibilidades de exportación, incluyendo juegos para navegadores web y dispositivos móviles.
- **RPG Maker MZ:** es la evolución de MV, con mejoras en el editor de mapas, las animaciones, el sistema de plugins y las herramientas de creación. También incorporó nuevas posibilidades para los sistemas de combate.
- **RPG Maker Unite:** es una versión especialmente interesante porque, a diferencia de las anteriores, funciona sobre Unity. Esto permite combinar la filosofía de creación sencilla de RPG Maker con las posibilidades de personalización y ampliación de un motor de videojuegos generalista.

Una de las grandes ventajas de RPG Maker es que permite centrarse en el diseño del videojuego sin tener que desarrollar desde cero sistemas tan complejos como los combates, los inventarios o la gestión de personajes. Sin embargo, también tiene una limitación importante: está muy orientado a los RPG tradicionales. Aunque mediante plugins, scripts y modificaciones podemos crear experiencias bastante diferentes, no es la herramienta más adecuada para desarrollar videojuegos de acción, plataformas o experiencias tridimensionales.

A pesar de estas limitaciones, RPG Maker ha tenido una enorme importancia en el desarrollo independiente. Su facilidad de uso ha permitido que muchos desarrolladores publiquen sus primeros videojuegos y que algunos proyectos terminen convirtiéndose en producciones comerciales de gran éxito. Algunos ejemplos conocidos son *To the Moon*, *OMORI* e *Ib*.&#x20;


## **Motores de uso propietario**

### **RE Engine**

[**RE Engine**](https://www.capcom.co.jp/ir/english/data/oar/2025/re-engine.html?utm_source=chatgpt.com) es un motor de videojuegos desarrollado internamente por Capcom. Su nombre procede de la expresión «Reach for the Moon», que representa la intención de la compañía de superar sus propios límites tecnológicos. Fue desarrollado inicialmente para *Resident Evil 7: Biohazard* y, desde entonces, se ha convertido en la principal herramienta tecnológica de la compañía.

Una de sus características más interesantes es que no está diseñado exclusivamente para un género concreto. Aunque inicialmente destacó por su capacidad para desarrollar videojuegos de terror con un apartado gráfico muy realista, también se utiliza para juegos de lucha, acción y aventuras. Esto permite a Capcom compartir herramientas, recursos y tecnologías entre diferentes equipos de desarrollo.

RE Engine destaca especialmente por sus sistemas de iluminación, materiales, renderizado y animación. También permite trabajar con diferentes plataformas y optimizar los recursos gráficos para cada una de ellas. Al tratarse de una tecnología propia, Capcom puede modificar el motor para adaptarlo a las necesidades concretas de cada videojuego, sin depender de las limitaciones de un motor comercial externo.

Actualmente, Capcom continúa desarrollándolo y ya trabaja en su siguiente evolución tecnológica, denominada REX (RE neXt Engine), que no pretende sustituirlo de golpe, sino incorporar progresivamente nuevas tecnologías.&#x20;


### **UBISOFT's ANVIL y Snowdrop**

[**Ubisoft's Anvil**](https://www.ubisoft.com/en-us/company/how-we-make-games/technology?utm_source=chatgpt.com) es uno de los motores de videojuegos propietarios de Ubisoft. Fue desarrollado originalmente para el primer *Assassin's Creed* y ha evolucionado a lo largo de los años para adaptarse a las necesidades de los diferentes equipos de desarrollo de la compañía.

Su especialidad es la creación de mundos abiertos tridimensionales, especialmente aquellos que requieren grandes escenarios, sistemas de inteligencia artificial, interacciones entre personajes y multitud de elementos dinámicos. Su arquitectura modular permite adaptar el motor a diferentes tipos de videojuegos, desde aventuras de mundo abierto hasta experiencias multijugador competitivas.

Por otro lado, Snowdrop es otro motor propietario de Ubisoft, desarrollado originalmente por Massive Entertainment para crear *Tom Clancy's The Division*. A diferencia de Anvil, Snowdrop destaca por su filosofía de desarrollo modular, su sistema de nodos y sus herramientas de iteración rápida. Esto permite a los desarrolladores experimentar con diferentes elementos del videojuego y modificar sistemas sin tener que reconstruir constantemente el proyecto.

Snowdrop se ha empleado en videojuegos de géneros muy diferentes, como *The Division*, *Mario + Rabbids: Kingdom Battle*, *Avatar: Frontiers of Pandora* y *Star Wars Outlaws*. Ambos motores representan la apuesta de Ubisoft por desarrollar tecnología propia y adaptarla a las necesidades de sus diferentes estudios.&#x20;



### **Decima**

[**DECIMA**](https://www.guerrilla-games.com/decima?utm_source=chatgpt.com) es un motor de videojuegos desarrollado por Guerrilla Games, estudio perteneciente a Sony Interactive Entertainment. Originalmente fue creado para la saga *Killzone*, pero alcanzó una enorme popularidad gracias a *Horizon Zero Dawn* y a su posterior utilización por parte de Kojima Productions para desarrollar *Death Stranding*.

Decima está especializado en la creación de grandes entornos tridimensionales, con especial atención a la calidad gráfica, la iluminación y la gestión de grandes cantidades de información. Su tecnología permite representar mundos abiertos muy detallados sin comprometer excesivamente el rendimiento.

Una de sus características más interesantes es su sistema NodeGraph, que permite construir diferentes comportamientos y sistemas mediante nodos conectados entre sí. Esta filosofía facilita que diseñadores y artistas puedan trabajar directamente con elementos como animaciones, lógica de juego, sonido, materiales y efectos sin depender constantemente del equipo de programación.

Además, Decima dispone de herramientas específicas para organizar el trabajo de grandes equipos de desarrollo, incluyendo sistemas de seguimiento, análisis, revisión de contenidos y control de calidad. No es un motor comercial disponible para el público general, sino una tecnología propietaria que Guerrilla comparte y adapta en colaboración con otros estudios, como Kojima Productions.&#x20;

### **REDengine (a punto de entrar en desuso)**

REDengine es un motor de videojuegos desarrollado internamente por CD Projekt RED. Fue creado para satisfacer las necesidades específicas de los videojuegos de rol de mundo abierto de la compañía y se utilizó por primera vez en *The Witcher 2: Assassins of Kings*.

A lo largo de sus diferentes versiones, REDengine fue incorporando mejoras en sus sistemas de iluminación, renderizado, animación, físicas y gestión de mundos abiertos. Su evolución permitió desarrollar videojuegos cada vez más ambiciosos, hasta alcanzar su versión más avanzada con *Cyberpunk 2077*.

Una de sus principales características es que estaba diseñado para trabajar con mundos abiertos muy complejos, donde es necesario gestionar grandes cantidades de personajes, escenarios, misiones, diálogos y elementos interactivos. Sin embargo, mantener y actualizar un motor propio para cada nueva generación de videojuegos suponía una inversión tecnológica considerable para el estudio.

Por este motivo, en 2022 CD Projekt RED anunció una alianza estratégica con Epic Games para utilizar Unreal Engine 5 en sus futuros proyectos. Esto supone el abandono progresivo de REDengine como tecnología principal de desarrollo, aunque el motor siguió utilizándose para el desarrollo de la expansión *Phantom Liberty* de *Cyberpunk 2077*.&#x20;




## **Motores en desuso**

### **FOX Engine**

FOX Engine fue un motor de videojuegos desarrollado por Kojima Productions para Konami. Su desarrollo comenzó con la intención de crear una tecnología capaz de desarrollar videojuegos de gran calidad gráfica y, al mismo tiempo, facilitar su adaptación a diferentes plataformas.

Su principal característica era su capacidad para representar escenarios tridimensionales con un alto nivel de detalle y gestionar sistemas complejos de iluminación, físicas y animaciones. También destacaba por permitir modificar los escenarios y observar los resultados prácticamente en tiempo real, lo que facilitaba mucho el trabajo de los diseñadores de niveles.

El motor alcanzó su mayor reconocimiento con *Metal Gear Solid V: The Phantom Pain*, donde demostró su capacidad para gestionar grandes escenarios abiertos, ciclos de día y noche, climatología dinámica y multitud de interacciones entre los personajes y el entorno.

Sin embargo, tras la salida de Hideo Kojima de Konami, la compañía dejó de utilizar FOX Engine como tecnología principal para sus nuevos videojuegos. La saga *Pro Evolution Soccer* también abandonó progresivamente este motor para adoptar Unreal Engine. Por tanto, aunque fue una tecnología muy avanzada para su época, actualmente se considera un motor en desuso.&#x20;


### **Luminous Engine**

Luminous Engine es un motor de videojuegos desarrollado por Square Enix y su antiguo estudio Luminous Productions. Fue concebido para aprovechar las posibilidades técnicas de la generación de PlayStation 4 y Xbox One, con especial atención a la iluminación, los materiales y la representación de escenarios tridimensionales de gran calidad.

Su principal característica era su enfoque hacia el realismo gráfico. Incorporaba sistemas avanzados de iluminación, simulación de materiales, partículas y renderizado, permitiendo desarrollar entornos muy detallados. También estaba diseñado para aprovechar las capacidades del hardware de PC y videoconsolas de altas prestaciones.

Su primer gran escaparate tecnológico fue *Final Fantasy XV*, un videojuego que sirvió para demostrar las capacidades del motor y que exigió una gran cantidad de trabajo de optimización. Posteriormente, se utilizó en *Forspoken*, que fue uno de sus últimos grandes proyectos.

En 2023, Square Enix integró Luminous Productions dentro de su estructura principal, poniendo fin a la existencia del estudio como entidad independiente. Aunque esto no significa necesariamente que toda su tecnología desapareciese, Luminous Engine dejó de ser la apuesta principal de la compañía para sus futuros desarrollos.&#x20;




### **UbiArt Framework**

UbiArt Framework es un motor de videojuegos desarrollado por Ubisoft, especialmente diseñado para crear videojuegos bidimensionales con una estética artística muy particular. Su principal objetivo era facilitar la creación de videojuegos 2D mediante herramientas que permitiesen integrar ilustraciones, animaciones y elementos visuales directamente en el entorno de juego.

Una de sus características más interesantes es su filosofía de trabajo basada en los recursos artísticos. Los diseñadores podían crear ilustraciones y animaciones y posteriormente incorporarlas al videojuego sin necesidad de reconstruir manualmente cada elemento dentro del motor. Esto permitía trabajar con estilos visuales muy elaborados, conservando la apariencia original de las ilustraciones.

El motor se hizo especialmente conocido gracias a videojuegos como *Rayman Origins*, *Rayman Legends* y *Child of Light*. Estos títulos destacan por su apartado artístico, sus animaciones fluidas y sus escenarios que parecen ilustraciones animadas.

UbiArt Framework fue una herramienta muy interesante para el desarrollo de videojuegos 2D, pero Ubisoft terminó orientando sus esfuerzos tecnológicos hacia otros motores, como Anvil y Snowdrop. No obstante, sigue siendo un ejemplo bastante representativo de cómo un motor puede diseñarse específicamente para potenciar una determinada filosofía artística y de desarrollo.&#x20;



Nintendo Everything+1









