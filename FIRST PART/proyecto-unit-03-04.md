# Mini proyecto parecido al examen.

## Crea una aplicación en flutter que tenga las siguientes características (8 puntos)

Tres pantallas, cada una con un número que indique cuál es de forma visual. El número de la pantalla debe aparecer centrado en la pantalla. En todas las pantallas debe haber algún tipo de navegación que permita ir de una pantalla a otra. La navegación se tiene que gestionar con go_router, pero no es necesario usar shell_route. Todas las pantallas tienen que tener un Scaffold.

- Crea una clase router para las rutas /pantalla1, /pantalla2 y /pantalla3. Crea también el punto de entrada con MaterialApp en el main. **(1 punto)**

- En la primera pantalla, haz que se vea un texto con el nombre. Este texto comienza vacío. Haz que el nombre se vea centrada. **(1 punto)**
- En la segunda pantalla, haz un TextField para editar el nombre que se verá en la primera pantalla. Maneja el nombre con Providers, pero el controlador con estados normales. **(2 puntos)**
- En la tercera pantalla, haz que se vea una lista de elementos que vamos añadiendo. Los elementos se añaden con un botón. Manéjalo con Providers asíncronos o FutureBuilder. Suponemos que el botón hace una consulta asíncrona (`Future<String> consulta()`) y devuelve un String cada vez. **(2 puntos)** Consigue **un punto extra** si lo haces tanto con ProviderAsync como con FutureBuilder.

- Diseña con drift una clase para una tabla, y su aplicación de base de datos, que represente un producto de supermercado(tipo, nombre, descripción, precio). El precio debe ser mayor que 0. Ninguno de los elementos puede estar vacío. El producto debe contar, además, con una id autoincremental. **(2 puntos)**

