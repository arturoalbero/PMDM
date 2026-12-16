# Motores de videojuegos

## Programación orientada a componentes

La mayoría de motores de videojuegos emplean, en mayor o menor medida, una filosofía de programación llamada Programación orientada a componentes.

Cada componente dispone de una serie de funcionalidades cerradas y los diferentes objetos programados lo que hacen es implementar diversos componentes en función de lo que tienen que hacer. De esta forma, se puede reutilizar código y facilitar el desarrollo.

Algunos motores, como Unity o Unreal, lo usan directamente y emplean la nomenclatura (objetos y componentes), mientras que otros lo emplean de forma más laxa, como Godot, en la que todos los objetos (nodos, en su nomenclatura propia) son o pueden ser componentes al mismo tiempo.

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

Unreal Engine empezó como un motor dedicado para los juegos Unreal y Unreal Tournament, en 1998 el primero, de los cuales hereda el nombre. Con Unreal Engine 2, el uso del motor se empezó a generalizar para shooters, como ***Bioshock***, aunque también sirvió para otros géneros como en el caso del juego de ***Harry Potter and the prisoner of Azkaban***.

La versión 3 empezó a usarse de forma mucho más generalizada, también en algunos juegos 2D como los ***Assassin's Creed Chronciles***. La saga de ***Batman Arkham*** se desarrolló con este motor, así como los primeros ***Borderlands***, ***DmC***, ***Injustice: Gods among us***, ***Life is Strange*** o la trilogía ***Mass Effect***. Su popularidad se hizo inmensa.

La versión 4 cuenta con los primeros juegos HD-2D de Square Enix, como ***Octopath Traveler***, así como con los remakes de ***Final Fantasy VII*** (***Remake***, ***Rebirth*** y ***Revelations***, que sale en 2027). Es uno de los motores más extendidos y pobló gran parte del catálogo de PS4, Xbox One y Nintendo Switch.

La versión 5 es todavía más popular, aunque ha dado pie a diversas controversias derivadas, principalmente, de su accesibilidad. Se acusa al motor de estar poco optimizado, cuando realmente lo que ocurre es que ahora es más accesible que nunca y, por lo tanto, más desarrollos (y menos optimizados) aparecen. El primer juego hecho con este motor fue Fortnite, y cuenta con títulos tan diversos como ***Clairobscure: Expedition 33***, ***Metal Gear Solid Delta: Snake Eater***, ***Hell is Us***,***Elliot and the Millenium Tales*** etc. Además, Unreal Engine 5 ha desbancado, en cierta manera, la hegemonía que ostentaba Unity en los desarrolladores independientes.

Unreal Engine se ha usado no solo para videojuegos, sino también para películas y series, como por ejemplo ***The Mandalorian***.


### **Unity**

- **Desarrollador:** Unity Technologies.
- **Juegos:** *Hollow Knight*, *Cuphead*, *Planet of Lana*

[**Unity**](https://unity.com/es) es uno de los motores de videojuegos más populares del mercado y uno de los principales competidores de Unreal Engine. Apareció por primera vez en 2005 y, actualmente, va por su versión 6. Su principal característica es su versatilidad: permite desarrollar videojuegos tanto en 2D como en 3D, y está especialmente extendido entre los estudios independientes y los equipos de desarrollo de tamaño medio. También se utiliza en aplicaciones de realidad virtual, realidad aumentada y simulaciones.

Unity emplea C# como lenguaje de programación principal. A diferencia de Unreal Engine, no dispone de un sistema de programación visual integrado equivalente a Blueprint de forma nativa en su flujo de trabajo tradicional, aunque existen herramientas visuales como Unity Visual Scripting. Su editor permite organizar los videojuegos mediante escenas y GameObjects. Los GameObjects son los elementos básicos de cualquier proyecto y pueden incorporar distintos componentes que determinan su comportamiento, como sistemas de físicas, renderizado, colisiones o scripts personalizados.

Una de sus mayores ventajas es su capacidad multiplataforma. Permite desarrollar un videojuego y adaptarlo a multitud de dispositivos y sistemas operativos sin tener que reconstruir todo el proyecto desde cero. Además, cuenta con una comunidad enorme, una documentación muy extensa y una tienda de recursos llamada Asset Store, donde se pueden adquirir o descargar modelos, animaciones, herramientas y otros elementos para los proyectos.

Unity también tuvo cierta polémica con su modelo de licencias en 2023, cuando anunció una tarifa basada en las instalaciones de los videojuegos, de forma retroactiva. Muchos desarrolladores abandonaron el motor y otros, como Godot Engine, salieron muy beneficiados entre el sector de desarrolladores aficionados, que empezaron a usarlo en detrimento de Unity. Sin embargo, esa tarifa fue cancelada en septiembre de 2024. Actualmente dispone de diferentes planes de suscripción, incluido uno gratuito con determinadas limitaciones.

Los juegos más populares desarrollados con Unity son ***Hollow Knight***, ***Hollow Knight: Silksong*** y ***Cuphead***. Otros títulos son ***Pokémon GO***, ***Ori and the Blind Forest***, ***Among Us***..

### **GameMaker**

- **Desarrollador:** YoYo Games.
- **Juegos:** *Undertale*, *Hotline Miami*.

[**GameMaker**](https://gamemaker.io/es) es un motor de videojuegos especializado principalmente en el desarrollo de videojuegos en 2D. Es especialmente popular entre desarrolladores independientes y principiantes, ya que permite crear videojuegos completos sin necesidad de tener conocimientos avanzados de programación. Además es gratuito, pagando una licencia solo si el juego se va a distribuir comercialmente (como Unreal Engine).

Su filosofía de trabajo se basa en los objetos, los eventos y las acciones. Los objetos representan los elementos que aparecen en el videojuego y pueden tener asociados diferentes eventos, como la creación, la colisión con otros objetos o la pulsación de una tecla. A cada evento se le asigna un comportamiento determinado, lo que permite construir la lógica del videojuego de manera bastante intuitiva.

GameMaker dispone de su propio lenguaje de programación, llamado GML (GameMaker Language), que permite desarrollar comportamientos complejos mediante código. También incorpora GML Visual, un sistema de programación visual basado en bloques que permite construir la lógica del videojuego sin escribir código directamente. Ambas modalidades son compatibles entre sí.

Aunque no está pensado para competir con Unreal Engine o Unity en el desarrollo de grandes producciones tridimensionales, es una herramienta muy potente para videojuegos bidimensionales. Su facilidad de uso y su rapidez de desarrollo lo han convertido en uno de los motores más conocidos dentro de la escena independiente.

Gamemaker fue publicado por primera vez en 2004, pero en 1999 se conocía como Animo. En 2012 se lanzó la versión Gamemaker Studio que ampliaba la capacidad multiplataforma del motor. Algunos de los juegos más famosos son ***Hotline Miami***, ***Spelunky***, ***Undertale*** o ***Hyper Light Drifter***.

### **RPG Maker**

- **Desarrollador:** Gotcha Gotcha Games (Grupo Kadokawa).
- **Juegos:** *OMORI*, *To the Moon*.

[**RPG Maker**](https://www.rpgmakerweb.com/) es un motor de videojuegos especializado en crear RPGs en 2D al estilo de 8 bits y 16 bits, que lleva dando guerra desde que yo era adolescente (la antigüedad).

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

A pesar de estas limitaciones, RPG Maker ha tenido una enorme importancia en el desarrollo independiente. No está pensado para crear juegos comerciales completos (es más bien como un juego en sí mismo), pero su facilidad de uso ha permitido que muchos desarrolladores publiquen sus primeros videojuegos y que algunos proyectos terminen convirtiéndose en producciones comerciales de gran éxito. Algunos ejemplos conocidos son *To the Moon*, *OMORI* e *Ib*.

### **CryEngine**

- **Desarrollador:** Crytek.
- **Juegos:** *Crysis*, *Hunt: Showdown*, *Kingdom Come: Deliverance II*


[**CryEngine**](https://www.cryengine.com/) es un motor de videojuegos desarrollado por Crytek, inicialmente creado para aprovechar las posibilidades gráficas de los ordenadores de altas prestaciones. Es especialmente conocido por su capacidad para representar entornos tridimensionales de gran calidad visual, con sistemas avanzados de iluminación, materiales, vegetación y representación de escenarios naturales.

Su principal herramienta de desarrollo es Sandbox, un editor visual que permite construir y modificar escenarios en tiempo real. Una de sus características más interesantes es que podemos observar los cambios directamente en el entorno de trabajo sin necesidad de compilar constantemente el videojuego. Esto facilita enormemente el diseño de niveles y la experimentación con los elementos del escenario.

Al igual que Unreal Engine, CryEngine permite trabajar mediante programación en C++ y dispone de herramientas visuales para construir diferentes comportamientos y sistemas. Sin embargo, su principal atractivo sigue siendo su apartado gráfico y su capacidad para desarrollar mundos tridimensionales detallados.

Su modelo de licencia es gratuito para comenzar a desarrollar, pero aplica una regalía del 5 % sobre los ingresos brutos anuales de cada proyecto que superen los primeros 5.000 dólares.


## **Motores de uso propietario**

### **RE Engine**

- **Desarrollador:** Capcom.
- **Juegos:** *Resident Evil 4 Remake*, *Devil May Cry 5*, *Onimusha: Way of the sword*

[**RE Engine**](https://www.capcom.co.jp/ir/english/data/oar/2025/re-engine.html?utm_source=chatgpt.com) es un motor de videojuegos desarrollado internamente por Capcom. Su nombre procede de la expresión «Reach for the Moon», que representa la intención de la compañía de superar sus propios límites tecnológicos. Fue desarrollado inicialmente para *Resident Evil 7: Biohazard* y, desde entonces, se ha convertido en la principal herramienta tecnológica de la compañía.

Hay que entender un poco la situación de la compañía en ese momento. Aunque ahora Capcom goza de una merecida fama entre los jugadores por la consistencia y calidad de sus títulos, hace 10 años la compañía estaba en plena crisis creativa. Había despedido a parte de sus grandes figuras, como Shinji Mikami, creadores de sagas tan importantes como Resident Evil, Street Fighter o Devil May Cry. Su popularidad había caído en picado e incluso se la conocía como Crapcom, por la irregularidad de sus lanzamientos y su cuestionable calidad.

La solución fue este motor. RE Engine se convirtió en la base de todos los lanzamientos de la compañía, con un equipo detrás que adaptaba el motor a las necesidades de cada juego, ampliándolo bajo demanda. De esta forma, poco a poco Capcom fue recuperando la confianza de los jugadores, siendo a día de hoy considerada junto a Nintendo una de las mejores y más fiables compañías. 

RE Engine destaca especialmente por sus sistemas de iluminación, materiales, renderizado y animación. También permite trabajar con diferentes plataformas y optimizar los recursos gráficos para cada una de ellas. 

Actualmente, Capcom continúa desarrollándolo y ya trabaja en su siguiente evolución tecnológica, denominada REX (RE neXt Engine), que no pretende sustituirlo de golpe, sino incorporar progresivamente nuevas tecnologías.

Todos los juegos desarrollados con posterioridad a *** Resident Evil 7*** (2017) de Capcom emplean este motor, desde los remakes de ***Resident Evil 2***, 3 y 4 hasta el más nuevo ***Resident Evil Requiem*** o el futuro ***Resident Evil Veronica***. También lo usan ***Onimusha: Way of the Sword***, ***Pragmata***, ***Monster Hunter: Wilds*** o ***Dragon's Dogma 2***. Además, su consistencia y adaptabilidad es vista como casi milagrosa, haciendo posible que los juegos más exigentes funcionen con requisitos modestos o consolas con menor potencia sin que los resultados se resientan.

### **UBISOFT's ANVIL y Snowdrop**

- **Desarrollador:** Ubisoft.
- **Juegos:** *Assassin's Creed Valhalla*, *Rainbow Six Siege*.

[**Ubisoft's Anvil**](https://www.ubisoft.com/en-us/company/how-we-make-games/technology?utm_source=chatgpt.com) es uno de los motores de videojuegos propietarios de Ubisoft. Fue desarrollado originalmente para el primer ***Assassin's Creed*** y ha evolucionado a lo largo de los años para adaptarse a las necesidades de los diferentes equipos de desarrollo de la compañía.

Su especialidad es la creación de mundos abiertos tridimensionales, especialmente aquellos que requieren grandes escenarios, sistemas de inteligencia artificial, interacciones entre personajes y multitud de elementos dinámicos. Su arquitectura modular permite adaptar el motor a diferentes tipos de videojuegos, desde aventuras de mundo abierto hasta experiencias multijugador competitivas.

Por otro lado, **Snowdrop** es otro motor propietario de Ubisoft, desarrollado originalmente por Massive Entertainment para crear ***Tom Clancy's The Division***. A diferencia de Anvil, Snowdrop destaca por su filosofía de desarrollo modular, su sistema de nodos y sus herramientas de iteración rápida. Esto permite a los desarrolladores experimentar con diferentes elementos del videojuego y modificar sistemas sin tener que reconstruir constantemente el proyecto.

Snowdrop se ha empleado en videojuegos de géneros muy diferentes, como ***The Division***, ***Mario + Rabbids: Kingdom Battle***, ***Avatar: Frontiers of Pandora***, ***Star Wars Outlaws*** o el nuevo ***Rayman Legends Retold***. Ambos motores representan la apuesta de Ubisoft por desarrollar tecnología propia y adaptarla a las necesidades de sus diferentes estudios.


### **Decima**

- **Desarrollador:** Guerrilla Games (Sony).
- **Juegos:** *Horizon Zero Dawn*, *Death Stranding*.

[**DECIMA**](https://www.guerrilla-games.com/decima?utm_source=chatgpt.com) es un motor de videojuegos desarrollado por Guerrilla Games, estudio perteneciente a Sony Interactive Entertainment. Originalmente fue creado para la saga ***Killzone***, pero alcanzó una enorme popularidad gracias a ***Horizon Zero Dawn*** y a su posterior utilización por parte de Kojima Productions para desarrollar ***Death Stranding***.

Decima está especializado en la creación de grandes entornos tridimensionales, con especial atención a la calidad gráfica, la iluminación y la gestión de grandes cantidades de información. Su tecnología permite representar mundos abiertos muy detallados sin comprometer excesivamente el rendimiento.

Una de sus características más interesantes es su sistema NodeGraph, que permite construir diferentes comportamientos y sistemas mediante nodos conectados entre sí. Esta filosofía facilita que diseñadores y artistas puedan trabajar directamente con elementos como animaciones, lógica de juego, sonido, materiales y efectos sin depender constantemente del equipo de programación.

Además, Decima dispone de herramientas específicas para organizar el trabajo de grandes equipos de desarrollo, incluyendo sistemas de seguimiento, análisis, revisión de contenidos y control de calidad. No es un motor comercial disponible para el público general, sino una tecnología propietaria que Guerrilla comparte y adapta en colaboración con otros estudios, como Kojima Productions.

### **REDengine** (a punto de entrar en desuso)

- **Desarrollador:** CD Projekt RED.
- **Juegos:** *The Witcher 3: Wild Hunt*, *Cyberpunk 2077*.

REDengine es un motor de videojuegos desarrollado internamente por CD Projekt RED. Fue creado para satisfacer las necesidades específicas de los videojuegos de rol de mundo abierto de la compañía y se utilizó por primera vez en ***The Witcher 2: Assassins of Kings***, aunque alcanzó su mayor popularidad con ***The Witcher 3***.

A lo largo de sus diferentes versiones, REDengine fue incorporando mejoras en sus sistemas de iluminación, renderizado, animación, físicas y gestión de mundos abiertos. Su evolución permitió desarrollar videojuegos cada vez más ambiciosos, hasta alcanzar su versión más avanzada con ***Cyberpunk 2077***.

Una de sus principales características es que estaba diseñado para trabajar con mundos abiertos muy complejos, donde es necesario gestionar grandes cantidades de personajes, escenarios, misiones, diálogos y elementos interactivos. Sin embargo, mantener y actualizar un motor propio para cada nueva generación de videojuegos suponía una inversión tecnológica considerable para el estudio.

Por este motivo, en 2022 CD Projekt RED anunció una alianza estratégica con Epic Games para utilizar Unreal Engine 5 en sus futuros proyectos. Esto supone el abandono progresivo de REDengine como tecnología principal de desarrollo, aunque el motor siguió utilizándose para el desarrollo de la expansión ***Phantom Liberty*** de ***Cyberpunk 2077***.


## **Motores en desuso**

### **FOX Engine**

- **Desarrollador:** Kojima Productions / Konami.
- **Juegos:** *Metal Gear Solid V: The Phantom Pain*, *PES 2015*.


FOX Engine fue un motor de videojuegos desarrollado por Kojima Productions para Konami. Su desarrollo comenzó con la intención de crear una tecnología capaz de desarrollar videojuegos de gran calidad gráfica y, al mismo tiempo, facilitar su adaptación a diferentes plataformas.

Su principal característica era su capacidad para representar escenarios tridimensionales con un alto nivel de detalle y gestionar sistemas complejos de iluminación, físicas y animaciones. También destacaba por permitir modificar los escenarios y observar los resultados prácticamente en tiempo real, lo que facilitaba mucho el trabajo de los diseñadores de niveles.

El motor alcanzó su mayor reconocimiento con ***Metal Gear Solid V: The Phantom Pain***, donde demostró su capacidad para gestionar grandes escenarios abiertos, ciclos de día y noche, climatología dinámica y multitud de interacciones entre los personajes y el entorno.

Sin embargo, tras la salida de Hideo Kojima de Konami, la compañía dejó de utilizar FOX Engine como tecnología principal para sus nuevos videojuegos. La saga ***Pro Evolution Soccer*** también abandonó progresivamente este motor para adoptar Unreal Engine. Por tanto, aunque fue una tecnología muy avanzada para su época, actualmente se considera un motor en desuso.

### **Luminous Engine**

- **Desarrollador:** Square Enix.
- **Juegos:** *Final Fantasy XV*, *Forspoken*.

Luminous Engine es un motor de videojuegos desarrollado por Square Enix y su antiguo estudio Luminous Productions. Fue concebido para aprovechar las posibilidades técnicas de la generación de PlayStation 4 y Xbox One, con especial atención a la iluminación, los materiales y la representación de escenarios tridimensionales de gran calidad. Esto se vio claramente en la demo técnica ***Agni's Philosophy***.

Su principal característica era su enfoque hacia el realismo gráfico. Incorporaba sistemas avanzados de iluminación, simulación de materiales, partículas y renderizado, permitiendo desarrollar entornos muy detallados. También estaba diseñado para aprovechar las capacidades del hardware de PC y videoconsolas de altas prestaciones.

Su primer gran escaparate tecnológico fue ***Final Fantasy XV***, un videojuego que sirvió para demostrar las capacidades del motor y que exigió una gran cantidad de trabajo de optimización. Posteriormente, se utilizó en ***Forspoken***, que fue uno de sus últimos grandes proyectos. ***Forspoken*** fue víctima del propio abandono por parte de la compañía, ya que provocó el fracaso obligando al equipo desarrollador a lanzarlo de forma prematura. Además, el juego fue objeto de ridiculización en las redes sociales por una frase suelta y sacada de contexto del personaje protagonista y una gran cantidad de opiniones negativas que se sumaron a la ola. 

En 2023, poco después del lanzamiento y fiasco -provocado- de ***Forspoken***, Square Enix integró Luminous Productions dentro de su estructura principal, poniendo fin a la existencia del estudio como entidad independiente. Aunque esto no significa necesariamente que toda su tecnología desapareciese, Luminous Engine dejó de ser la apuesta principal de la compañía para sus futuros desarrollos.

Curiosamente, con los años más gente ha puesto en valor el juego de ***Forspoken*** y con él los resultados alcanzados por el motor ***Luminous Engine***. Aunque nunca ha llegado a ser considerado una "obra maestra incomprendida", desde luego ya no se considera "el peor juego de la historia", sino un buen juego con mecánicas toscas -que salió a un precio desorbitado y con un arranque de la historia muy flojo-, que pudo haber sido mejor, pero que es divertido si le das una oportunidad para poder ver su mundo abierto.

### **UbiArt Framework**

- **Desarrollador:** Ubisoft.
- **Juegos:** *Rayman Legends*, *Child of Light*.

UbiArt Framework es un motor de videojuegos desarrollado por Ubisoft, especialmente diseñado para crear videojuegos bidimensionales con una estética artística muy particular. Su principal objetivo era facilitar la creación de videojuegos 2D mediante herramientas que permitiesen integrar ilustraciones, animaciones y elementos visuales directamente en el entorno de juego. El creador de Rayman, Michel Ancel, estuvo muy implicado en este motor, ya que quería una herramienta para ilustradores, y no solo para informáticos.

De esta forma, una de sus características más interesantes es su filosofía de trabajo basada en los recursos artísticos. Los diseñadores podían crear ilustraciones y animaciones y posteriormente incorporarlas al videojuego sin necesidad de reconstruir manualmente cada elemento dentro del motor. Esto permitía trabajar con estilos visuales muy elaborados, conservando la apariencia original de las ilustraciones.

El motor se hizo especialmente conocido gracias a videojuegos como *Rayman Origins*, *Rayman Legends* y *Child of Light*. Estos títulos destacan por su apartado artístico, sus animaciones fluidas y sus escenarios que parecen ilustraciones animadas.

UbiArt Framework fue una herramienta muy interesante para el desarrollo de videojuegos 2D, pero Ubisoft terminó orientando sus esfuerzos tecnológicos hacia otros motores, como Anvil y Snowdrop. No obstante, sigue siendo un ejemplo bastante representativo de cómo un motor puede diseñarse específicamente para potenciar una determinada filosofía artística y de desarrollo.


# Implantación de los seis motores accesibles para el público general

Si comparamos estos seis motores, encontramos una diferencia bastante grande entre ellos. **Unreal Engine y Unity dominan el desarrollo profesional, Godot está creciendo especialmente entre desarrolladores independientes y los otros tres ocupan nichos más específicos.**

Pero hay algo importante: el motor más utilizado no es necesariamente el que produce los juegos con más ventas. Unity, por ejemplo, tiene una presencia enorme en cantidad de juegos pequeños, mientras que Unreal tiene mucho peso en producciones de mayor presupuesto.

Voy a comparar su implantación en tres ámbitos: industria profesional, desarrollo indie y uso entre aficionados.

## **1. Uso de los motores en la industria**

Una referencia interesante es la encuesta *The State of Game Development 2025*, de JetBrains, que diferencia entre estudios AAA, estudios medianos e independientes y aficionados.

Estos son sus resultados:

| Motor         | Estudios AAA | Indie/medianos | Aficionados |
| ------------- | ------------ | -------------- | ----------- |
| Unity         | 64 %         | 63 %           | 57 %        |
| Unreal Engine | 55 %         | 38 %           | 28 %        |
| Godot         | 19 %         | 18 %           | 31 %        |
| CryEngine     | 8 %          | 3 %            | 0 %         |
| GameMaker     | 7 %          | 3 %            | 5 %         |
| RPG Maker     | 6 %          | 3 %            | 5 %         |


De estos datos se extraen algunas conclusiones interesantes:

- **Unity** es extraordinariamente transversal. Está muy implantado en estudios profesionales y también entre aficionados.
- **Unreal Engine** tiene una presencia especialmente fuerte en estudios grandes, aunque también es bastante utilizado por desarrolladores independientes.
- **Godot** destaca entre aficionados y pequeños desarrolladores. Su penetración entre aficionados supera incluso a la de Unreal.
- **CryEngine** tiene una presencia reducida y bastante especializada.
- **GameMaker y RPG Maker** tienen comunidades relativamente pequeñas en comparación con los dos grandes, pero siguen siendo herramientas conocidas y utilizadas.

## **2. ¿Qué motores se utilizan para publicar juegos?**


El informe *The Big Game Engine Report 2025*, de Video Game Insights, estudió más de 13.000 juegos de Steam. Para los lanzamientos de 2024, estimó esta distribución:

![alt text](image.png)

Esto nos permite extraer algunas conclusiones:

- Unity produce una cantidad enorme de juegos publicados.
- Unreal tiene una cuota de lanzamientos inferior, pero sus juegos suelen tener presupuestos y expectativas comerciales mayores.
- Godot está consiguiendo una presencia cada vez más visible.
- GameMaker mantiene una presencia apreciable en el desarrollo 2D.
- RPG Maker y CryEngine tienen una presencia menor en este conjunto de datos.

## **3. Situación actual de cada motor**

**1. Unreal Engine**
![Pine Forest Pack | Fab](https://images.openai.com/static-rsc-4/V5NXMFnUo8X1rGU4gDq5SrE9cCoa7EQXSBRx8uH4O_ATIriM_2eN1VN-t0fFwr5R5aEp9nTk8lsSTG05b8_j-kbEosn-Cp75va_sYYKEIILJGO0Dt9cBDfQaqh146-aGC0Ea3xnzE_CZQiKVQhJokJ2hTfx8W24DJT7UqgxzzjI?purpose=inline)

**Muy alta implantación**

Especialmente fuerte en AAA, juegos 3D de gran calidad gráfica, shooters, simulación y producciones de alto presupuesto. También se utiliza en cine y visualización arquitectónica.


**2. Unity**
![Graphics and rendering tips from Survival Kids](https://images.openai.com/static-rsc-4/vvgQ481k5MTUkqwBzxrYerG9LQV6TUYHZRDhhpfs560Q6Jvwij8vLkdQePnkZdM7IdiVIy6qRDcMD6DrVk1JdX-jhi7snu1IpC4BVjOSCutRb2iI_YmzP6Iz-2pfe-67PmcdxR2bnMjeIsR5DvcMYOZRVyDuMLNZfirEH5BUyUo?purpose=inline)

**Muy alta implantación**

Muy extendido en móviles, juegos 2D, 3D indie, realidad virtual y realidad aumentada. Es uno de los motores más versátiles y con mayor ecosistema de desarrolladores.


**3. Godot**
![Godot 4.6: What changes for you | GDQuest Library](https://images.openai.com/static-rsc-4/4TfgF6z_P-d7OOYYbYWuZQsTRIKgdbnT3g-CK3ceW8FIYblxKGIe5Gw8go2OIFNFynyZR8hzqxlQL-AO72-gP6yqYyJU1FnD_5Pe2orL68x0mjD7--ajE9CD8MZs1qI9xNRUeJVTUIi_NCTZ5_s6juybamZksl4L2ctyNo3kfZA?purpose=inline)

**En crecimiento**

Muy popular en el entorno indie y de código abierto. Destaca en 2D, proyectos pequeños y medianos, prototipos y juegos 3D de alcance moderado.


**4. CryEngine**
![CRYENGINE | News: Crytek Announces the Arrival of the New CRYENGINE®](https://images.openai.com/static-rsc-4/BZ8OUxTxjD6MW8A9P1Vv3JUJmoff-VKEHK0decON6PqGLA3NHTtY3QBYSsC5qPS6rgZbJgpVFPMLiRxCwbkeIxCJ80oWTbQfqbL5bLFnJdoUwiXacvoMuaz_gnErFu6dWTQDua4ktXw21OpW0YVYYMfUA1B3W8eyoCLJvl5hYGg?purpose=inline)

**Uso reducido**

Conocido por sus capacidades gráficas y su legado tecnológico, pero con un ecosistema de desarrolladores y una adopción comercial mucho menores que Unity y Unreal.


**5. GameMaker**
![GameMaker is launching GMRT, a new modern runtime with source access | GamingOnLinux](https://images.openai.com/static-rsc-4/SG91ir44yVF-5BSkmVknbKn8MXcsMbR5u_TnfZhx32i4LxUOchoF9CvVk4KhxdDot9USqvupkcyNvElUPnYLrlWUlE6MrMC0F_QIEdTIAPovuAU8uO8zO5GKvBdnvygp6m61VzPp5EV27M0xzMAERjkKX5l3ProJBrcEiiukl3g?purpose=inline)

**Nicho consolidado**

Tiene una presencia importante en el desarrollo 2D, especialmente en plataformas, juegos pixel art y proyectos indie. Su relevancia es mayor de lo que sugieren las cifras generales de la industria.


**6. RPG Maker**
![Save 30% on RPG Maker MV - Weird and Creepy Monsters Pack on Steam](https://images.openai.com/static-rsc-4/ziPDItr0DtfciUU1sFZ8G5Wdl2xx_-pBMV-WywJrS374oYdkWZF5YJnY2A2RE2vlsQBI1Ft-Io0WnPWFgdpFnDppul13ZGe2XYdUVU_RD1IwuYntS3TfD6KY70vj5gijzLlTCxZGlsd1oCQFFckQXV09Bc5NCRSPsyd7ynQtakg?purpose=inline)

**Nicho especializado**

Tiene una comunidad muy concreta y consolidada, dedicada principalmente a RPG por turnos, aventuras narrativas y juegos de estética JRPG. Su cuota general es pequeña, pero tiene una identidad muy reconocible.

## **4. Cómo está cambiando el panorama**

A continuación, la encuesta GDC 2026, que pregunta por el motor principal utilizado por los desarrolladores.

| Motor              | Uso como motor principal |
| ------------------ | ------------------------ |
| Unreal Engine      | 42 %                     |
| Unity              | 30 %                     |
| Motores propios    | 19 %                     |
| Otras herramientas | 5 %                      |
| No especificado    | 3 %                      |

Godot aparece con una presencia creciente, especialmente entre los nuevos estudios independientes: alcanza el 11 % en ese segmento.

Esto apunta a dos tendencias:

1. Unreal está ganando terreno en el desarrollo profesional de mayor presupuesto.
2. Godot está consolidándose como una alternativa real para desarrolladores independientes, especialmente por ser gratuito, abierto y sin dependencia de un proveedor comercial.

# Vídeos recomendados sobre motores de videojuegos

- [Sobre Fox Engine](https://www.youtube.com/watch?v=aB5qxp6SPPQ)
- [Sobre Luminous Engine](https://www.youtube.com/watch?v=wWBQckTix4A)
- [Sobre Decima Engine](https://www.youtube.com/watch?v=4ZSB4gOU6v8)
- [Sobre RE Engine](https://www.youtube.com/watch?v=MKDpbswEALs)
- [Sobre UbiArt](https://www.youtube.com/watch?v=mkDTF_WrMi0)
- [Sobre CryEngine](https://www.youtube.com/watch?v=AGNz-ytoP3g)
- [Decompilación, recompilació y ports](https://www.youtube.com/watch?v=lpOEhtoc3DY)
-  [Sobre la dificultad de programar para Nintendo 64](https://www.youtube.com/watch?v=gRslfM-MOOw)
- [Cómo Snowdrop ayudó a Rayman Legends Retold a cobrar vida -vídeo oficial-](https://www.youtube.com/watch?v=on1U9A8VvqM)
- [The technologies of Forspoken -oficial-](https://www.youtube.com/watch?v=Bq_eXMA5KqM)

> **ACTIVIDAD 1:** Infórmate sobre cómo desarrolla los juegos Nintendo, por ejemplo *The Legend of Zelda: Ocarina of Time* (2026) y *StarFox* (2026). Son motores propietarios sin nombre, pero puedes sacar información de [**entrevistas a desarrolladores**](https://www.nintendo.com/es-es/Noticias/2026/Noviembre/Pregunta-al-desarrollador-volumen-24-The-Legend-of-Zelda-Ocarina-of-Time-Capitulo-1-3230318.html). ¿Qué mecánica introdujo ***The Legend of Zelda: Ocarina of Time*** en 1998 que todavía sigue siendo muy relevante en la actualidad -en juegos como, por ejemplo, ***Dark Souls***?

> **ACTIVIDAD 2:** Elige uno de los 5 motores accesibles que no vamos a trabajar (UNREAL, UNITY, CRYENGINE, RPG MAKER -no recomendado, por no ser gratuito- y GAMEMAKER) y realiza un pequeño *quickstart tutorial*. Documenta el proceso, empezando por la búsqueda del tutorial de *quickstart*. Adjunta además un pequeño vídeo del proyecto funcionando. 
>
>**Un tutorial de *quickstart* no te debería llevar más de 1 hora, busca uno corto**

# Preguntas tipo para el examen

- 1. ¿Qué es el sistema Blueprint y en qué motor se emplea?
- 2. ¿Qué es el sistema de nodos y en qué motor se emplea?
- 3. ¿Qué es aproximadamente la programación orientada a componentes?
- 4. ¿Qué coste tiene el motor Unreal Engine para el usuario?
- 5. ¿Qué tipo de licencia tiene el motor Godot Engine?
- 6. ¿Qué motor se usa en el juego *Horizon Zero Dawn*?
- 7. Menciona un juego hecho con FOX Engine y otro con REDEngine.
- 8. ¿Qué motores usan principalmente las compañías Ubisoft y Capcom?
- 9. ¿Cuál es la versión que usa Square Enix de qué motor para la mayoría de sus juegos modernos?
- 10. ¿Qué pasó con Luminous Engine?
- 11. ¿En qué motor se hizo el juego Undertale y el juego Hyper Light Drifter?
- 12. ¿Qué es Verse?
- 13. ¿Qué pasó con Unity en 2023 y cómo influyó eso en Godot Engine?
- 14. ¿Qué motor de entre estos tienen una menor implantación entre aficionados? Unreal Engine, Unity, Godot, CryEngine, RPG Maker, Gamemaker.
- 15. ¿Qué mecánica introdujo ***The Legend of Zelda: Ocarina of Time*** en 1998 que todavía sigue siendo muy relevante en la actualidad -en juegos como, por ejemplo, ***Dark Souls***?
- 16. ¿De dónde viene el nombre de Unreal Engine?
- 17. ¿Cuál es la importancia del RE Engine dentro de la empresa Capcom y por qué?
- 18. ¿Qué motor usa *Undertale*?
- 19. ¿Por qué CDProjekt RED está abandonando progresivamente el uso de RED Engine?
- 20. ¿Cuáles son las diferencias más llamativas entre Unreal Engine 5 y el futuro Unreal Engine 6?
- 21. ¿En qué motor está desarrollado ***Rayman Legends Retold***?
- 22. ¿A qué se debe la creciente mala fama y las acusaciones de falta de optimización de Unreal Engine en su versión 5?
- 23. ¿En qué motor está desarrollado *Pragmata*?
- 24. ¿Cuál era la característica principal que demandaba Michel Ancel para **Ubi Art Framework**?
- 25. ¿Qué motor dejó de emplearse en qué compañía por la salida de un desarrollador? ¿De qué desarrollador?
- 26. ¿Qué motor se usa para el juego ***Hollow Knight***?
- 27. ¿Cuál es el principal uso del motor **ANVIL** de Ubisoft?
- 28. ¿Cuál es la característica más llamativa de **Cry Engine**?
- 29. ¿Qué motor de videojuegos se ha utilizado en películas y series de animación?
- 30. ¿Por qué la comunidad de aficionados considera que el motor RE Engine tiene cualidades casi milagrosas?

