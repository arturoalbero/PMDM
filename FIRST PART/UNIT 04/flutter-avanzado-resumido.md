# MANEJO DE ESTADOS

## 1. Mecanismos para el cambio de estado en Flutter

En Flutter hay varias formas de cambiar el estado de una aplicación. Hasta ahora hemos usado `setState` y `StateFulWidget` para conseguirlo, pero tenemos las siguientes:

- `setState`, para estados locales que permanecen en el widget
- `ValueNotifier` y `ChangeNotifier`, para encapsular cambios simples y notificar a la interfaz.
- `Provider`, que permite compartir información y notificadores a través del árbol de widgets.
- `BLoC` o `Cubit`, que comparten el estado usando eventos y streams.
- `Riverpod`, que evita por completo BuildContext.

## 2. ValueNotifier

ValueNotifier nos permite fácilmente compartir un valor entre varios widgets, sin necesidad de transferirlos. Funciona como una especie de variable global que notifica a todo aquel que lo escuche. Necesitamos por un lado una variable `ValueNotifier`, donde se almacena el valor que queremos compartir, y por otro lado un widget `ValueListenableBuilder`, que nos permite escuchar a un `Notifier` y reaccionar cuando su valor cambie. En ambos casos, se trata de elementos genéricos, por lo que hay que indicar entre `<>` el tipo de dato al que hacen referencia.

```dart
//Primero creamos el notifier. Puede ser una variable o incluso una clase que encapsule varios métodos. Esta es la forma más sencilla
final contador = ValueNotifier<int>(0);

class ContadorScreen extends StatelessWidget {
  const ContadorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        //Este Widget es el que escuchará al Notifier.
        ValueListenableBuilder<int>(
            //indicamos el Notifier al que escucha
          valueListenable: contador,
          //Construimos el widget que queremos que reaccione al cambio de forma normal
          builder: (context, value, child) {
            return Text("Contador: $value");
          },
        ),
        //Los widgets que efectúan el cambio, pero no reaccionan a él, no necesitan estar en el Listenable.
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => contador.value++,
              child: Icon(Icons.add),
            ),
            ElevatedButton(
              onPressed: ()=> contador.value--, 
              child: Icon(Icons.remove)
              )
          ],
        ),
      ],
    );
  }
}
```

`ValueNotifier` es simple, pero efectivo. Sin embargo, tiene muchas limitaciones que lo hacen menos conveniente cuando la complejidad del estado a manejar crece. Para ello, existen otras herramientas como Riverpod.

> **ACTIVIDAD:** Crea una aplicación con 2 pantallas. En todas ellas se ve un nombre, pero el nombre solo se edita en la segunda pantalla, con un TextField. Usa ValueNotifier.

## 3. Riverpod

Riverpod es una librería de manejo de estados, en la cual usamos providers para exponer datos, servicios o lógica, y los consumimos de forma reactiva desde la interfaz de usuario.

Para instalar Riverpod necesitamos añadirlo al proyecto:
```shell
flutter pub add fluter_riverpod
```

Además, si queremos trabajar con anotaciones tenemos que añadir las siguientes librerías:

```shell
flutter pub add riverpod_annotation
flutter pub add --dev riverpod_generator build_runner
```

### 3.1 Trabajar con Providers, Notifiers y Consumers

Para poder usar Riverpod en nuestro proyecto, tenemos que envolver la aplicación principal en un `ProviderScope`. Es decir, pasamos de esto:

```dart
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}
```
a esto:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}
```

Podemos hacerlo fácilmente usando la herramienta de refactorización y eligiendo `wrap with widget...`. Luego sustituimos widget por `ProviderScope`.

![alt text](image.png)

Para poder trabajar dentro, usaremos `Provider` que serán consumidos por `ConsumerWidget`.

Podemos observar el siguiente código para verlo funcionar en su forma más básica, sin cambios:

```dart
void main() {
  runApp(ProviderScope(child: const MainApp()));
}

//creamos un PROVIDER con una referencia para identificarlo. Devuelve un string.
final appNameProvider = Provider<String>((ref){
  return 'Counter';
});

//Creamos un Consumer
class AppTitle extends ConsumerWidget{
  const AppTitle({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    //Con el método watch, teniendo en cuenta la referencia ref, el widget escucha al Provider
    final appName = ref.watch(appNameProvider);

    return Text(appName);
  }
  
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: Center(
          //Llamamos al consumer
          child: AppTitle(),
        ),
      ),
    );
  }
}
```

Si queremos que el valor cambie, usamos un Notifier. A continuación, el código explicado:

```dart
//Creamos un Notifier
class CounterNotifier extends Notifier<int> {
  //Valor inicial del estado
  @override
  int build() {
    return 0;
  }

  //Modificadores del estado
  void increment() => state++;
  void decrement() => state--;
  void reset() => state = 0;
}

//Creamos un provider con el tipo de Notifier y el dato del estado.
//Los notifier tienen una propiedad new que devuelve un objeto nuevo
//Es equivalente a () => CounterNotifier()
final counterProvider = NotifierProvider<CounterNotifier, int>(
  CounterNotifier.new,
);

//Creamos el consumer
class CounterText extends ConsumerWidget {
  const CounterText({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    //COUNT vigila los cambios en el provider
    final count = ref.watch(counterProvider);

    return Column(
      children: [
        Text('Counter: $count'),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              //read nos permite leer el notifier de counterProvider y usar sus métodos
              onPressed: () => ref.read(counterProvider.notifier).increment(),
              child: Text("+"),
            ),
            ElevatedButton(
              onPressed: () => ref.read(counterProvider.notifier).decrement(),
              child: Text("-"),
            ),
          ],
        ),
      ],
    );
  }
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        //Añadimos el CONSUMER a nuestra app
        body: Center(child: Column(children: [AppTitle(), CounterText()])),
      ),
    );
  }
}
```

De esta forma, podemos controlar estados más complejos de forma sencilla. La regla es crear un Provider para almacenar los estados, un Notifier con dicho Provider y el tipo de dato que almacena, y un Consumer para mostrar los cambios.

### 3.2 ConsumerStatefulWidget

ConsumerStatefulWidget combina los estados de Riverpod (que son globales a toda la aplicación) con los estados normales (que son propios del Widget y no se comparten con otros).

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

//Definimos un notificador de Strings
class UserNameNotifier extends Notifier<String> {
  @override
  String build() => '';

  void changeName(String name) {
    state = name;
  }
}

//Creamos su provider como antes
final userNameProvider = NotifierProvider<UserNameNotifier, String>(
  UserNameNotifier.new,
);

//Creamos el Consumer, pero esta vez como StatefulWidget

class NameForm extends ConsumerStatefulWidget {
  const NameForm({super.key});
  //En lugar de un State, va a tener un ConsumerState
  @override
  ConsumerState<NameForm> createState() => _NameFormState();
}

// CREAMOS LA CLASE DEL ESTADO
// Esta clase ya incorpora ref como propiedad heredada, así que no la necesitamos en el build.

class _NameFormState extends ConsumerState<NameForm> {
  final _nameController = TextEditingController();

  //dispose sirve para liberar recursos, se ejecuta cuando el widget se elimina
  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(controller: _nameController,),
        FilledButton(
          onPressed: () {
            // Podemos usar la propiedad ref porque está heredada
            //En este caso, leemos el providery luego cambiamos el nombre
            ref
                .read(userNameProvider.notifier)
                .changeName(_nameController.text.trim());
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}
```

Luego simplemente añadimos el widget `NameForm` a nuestra aplicación y ya lo podemos usar.

> **ACTIVIDAD:** Crea una aplicación con tres pantallas, en la segunda puedes introducir un texto con un text field y en la tercera tienes un contador. En la primera, debe aparecer tanto el resultado del conteo como el texto introducido. Usa Riverpod y los dos tipos de consumer que hemos visto.

### 3.3 Providers y datos asíncronos

Provider también puede usarse de forma asíncrona como alternativa a `FutureBuilder`. Usaremos `FutureBuilder` cuando los datos asíncronos afecten solamente al widget en sí mismo, y `AsyncNotifier` cuando los datos sean compartidos entre varios widgets de la aplicación. Nos puede servir para gestionar cosas tan diversas como:

- Obtener una lista de usuarios o datos desde una API.
- Cargar productos de una base de datos.
- Gestionar un login.
- Crear, editar o eliminar elementos.
- Recargar datos después de realizar una operación.

El uso es muy sencillo y muy similar a lo que hemos visto hasta ahora. Lo primero es crear un Notifier, pero asíncrono. Se crea igual que el Notifier normal, pero cambian los tipos de datos. Podemos añadirle, igual que antes, funciones que podríamos querer usar.

```dart
class UserAsyncNotifier extends AsyncNotifier<String>{
  //función de construcción principal, simulamos un retraso con delayed
  @override
  FutureOr<String> build() async {
    await Future.delayed(const Duration(seconds: 4));
    return 'Dato con retraso';
  }

  //Función que añadimos para poder cambiar el estado interno
  void changeName(String n){
    state = AsyncData(n);
  }
  
}
```
> `FutureOr` es un tipo de unión en Dart que representa valores que pueden ser de un tipo específico (T) o una Future de ese mismo tipo. Su propósito principal es permitir que las funciones o callbacks acepten tanto resultados síncronos como asíncronos, evitando la necesidad de envolver valores inmediatos en una Future innecesaria.

Una vez hecho el Notifier, creamos el provider que se de forma análoga al normal, pero usando sus variantes asíncronas:

```dart
final userProviderAsync = AsyncNotifierProvider<UserAsyncNotifier, String>(UserAsyncNotifier.new);
```

Ahora bien, donde sí que cambia el uso es cuando lo queremos consumir. Para poder consumirlo, debemos crear una variable en el método `build` del consumer, como hacíamos de forma normal. Esa variable usará `ref.watch()` sobre el provider asíncrono.

Esa variable tiene un método `when()` que nos permite devolver un widget distinto según los tres estados que puede tener una variable asíncrona: `en espera`, `error` y `finalizado`. Por lo tanto, en lugar de colocar un Widget, colocamos la variable con el método when y dentro funciones anónimas que creen los diferentes widgets según la ocasión:

```dart
userAsyncState.when(
        
  //EL DATO QUE RECIBIMOS FINALMENTE
  data: (asyncDataReceived)=> Text(asyncDataReceived),
  //LO QUE SE VISUALIZA EN CASO DE ERROR 
  error: (error, stackTrace) => Text("Error: $error - $stackTrace"),
  //LO QUE SE VISUALIZA MIENTRAS NO TENEMOS EL DATO
  loading: ()=> Text("En espera")
)
```

Observa el ConsumerWidget entero, para verlo en contexto:

```dart
//Creamos el consumer
class CounterText extends ConsumerWidget {
  const CounterText({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    //COUNT vigila los cambios en el provider
    final count = ref.watch(counterProvider);
    final name = ref.watch(userNameProvider);

    //ASYNC PROVIDER => provider asíncrono
    final userAsyncState = ref.watch(userProviderAsync);

    return Column(
      children: [
        Text('Counter: $count con nombre ${(name!="")?name:"desconocido"}'),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              //read nos permite leer el notifier de counterProvider y usar sus métodos
              onPressed: () => ref.read(counterProvider.notifier).increment(),
              child: Text("+"),
            ),
            ElevatedButton(
              onPressed: () => ref.read(counterProvider.notifier).decrement(),
              child: Text("-"),
            ),
            
          ],
        ),
        NameForm(),
        Divider(),
        //ASYNC PROVIDER => colocamos la variable con el método when en lugar de un widget normal
        userAsyncState.when(
          //EL DATO QUE RECIBIMOS FINALMENTE
          data: (asyncDataReceived)=> Text(asyncDataReceived),
          //LO QUE SE VISUALIZA EN CASO DE ERROR 
          error: (error, stackTrace) => Text("Error: $error - $stackTrace"),
          //LO QUE SE VISUALIZA MIENTRAS NO TENEMOS EL DATO
          loading: ()=> Text("En espera")
          )
      ],
    );
  }
}
```

> **ACTIVIDAD:** Haz una aplicación con dos ventanas. En una haz que se conecte a la API healthys con la que hemos trabajado y que puedas escribir en un textfield el endpoint al que queremos conectarnos. Si escribes un endpoint incorrecto, que devuelva error. Si escribes un endpoint correcto, que guarde la información. Dicha información se verá en la otra ventana. Usa AsyncNotifier.

----
https://bettercoding.dev/drift-sqlite-database-flutter/ 

# PERSISTENCIA

## 1. Diferentes métodos de persistencia

Existen varios métodos para garantizar la persistencia de datos en flutter. Por un lado, si queremos guardar datos sencillos podemos usar `shared_preferences` y `flutter_secure_storage`, en función de si queremos encriptación o no. Por otro lado, podemos usar bases de datos locales, integradas en la aplicación, a través de paquetes como `drift`. Por último, podemos usar bases de datos en la nube a través de servicios como `supabase`.

En cualquier caso, para comenzar a emplear cualquiera de estos mecanismos deberemos instalar las dependencias necesarias. En este documento trabajaremos con `Drift`, pero, a continuación, un enlace a los tutoriales de los otros métodos comentados:

- [Cómo usar `shared_preferences`.](https://pub.dev/packages/shared_preferences)
- [Cómo usar `flutter_secure_storage`.](https://pub.dev/packages/flutter_secure_storage)
- [Cómo usar `supabase` en flutter](https://supabase.com/docs/guides/getting-started/quickstarts/flutter). 

> **ACTIVIDAD:** Realiza el tutorial quickstart de supabase en un proyecto aparte.

## 2. Bases de datos locales con Drift

### 2.1 Preparación del proyecto y descarga de las dependencias

Drift es una de las formas que tenemos para gestionar la persistencia de datos en Flutter. Funciona sobre una base de datos SQLite, que se integra en la aplicación de forma local.

Para poder usar Drift y combinarla con la potencia de Riverpod, vamos a necesitar integrar en el paquete las dependencias `drift`, `drift_flutter`, `drift_dev` y `build_runner`, además de `riverpod` y `freezed`. Podemos instalarlas con el siguiente comando:

```sh
flutter pub add drift drift_flutter flutter_riverpod freezed_annotation json_annotation riverpod_annotation dev:build_runner dev:riverpod_generator dev:freezed dev:json_serializable dev:drift_dev
```

`drift` delega mucho su funcionamiento en la generación de código. Cada vez que cambiemos algo que ataña a `drift`, debemos reconstruir las clases generadas con el siguiente comando de `dart`:

```sh
dart run build_runner watch --delete-conflicting-outputs    
```

Para que `drift` funcione, necesitamos crear el esquema de la base de datos, la base de datos en sí misma y los repositorios mediante los cuales podemos manipular los datos. Típicamente, los archivos referentes a la base de datos se almacenan en una subcarpeta `/database/`.

Además, si queremos que nos funcione en el navegador, necesitamos descargar dos archivos y colocarlos en la carpeta `/web`: [`sqlite3.wasm`](https://github.com/simolus3/sqlite3.dart/releases) y [`drift_worker.js`](https://github.com/simolus3/drift/releases). Son archivos en web assembly y javascript respectivamente que permiten la gestión de bases de datos en proyectos web.

> **NOTA:** En la web los datos se guardan dentro del propio navegador, no en un archivo. Si el usuario borra los datos del sitio, se pierden. Además, según las funciones que soporte cada navegador, Drift elige automáticamente la forma de almacenamiento más adecuada.

## 2.2 Creación de las tablas

Antes de poder hacer nada con nuestra base de datos, debemos crear las tablas y la aplicación de base de datos. Después, debemos generar el código para poder seguir trabajando con los repositorios que se generen automáticamente.

Lo primero es importar los paquetes de `drift` necesarios:

```dart
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

// Esta indicación sirve para notificar que este archivo se genera automáticamente.
part 'app_database.g.dart';

// Creación de la tabla
class Cakes extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  IntColumn get yummyness => integer()();
}
```
Una tabla en `drift` es una clase que extiende la clase `Table`. Usa sus propios tipos de datos de columna. En este caso, los datos se están creando mediante anotaciones get.

```dart
IntColumn get id => integer().autoIncrement()();
```
Creamos la id, que se asigna automáticamente como clave primaria. Le decimos que es un entero y que es autoincremental.

```dart
TextColumn get name => text()();
IntColumn get yummyness => integer()();
```
Aquí creamos el resto de atributos de la entidad Cake.

## 2.3 Creación de la aplicación de base de datos
En el mismo archivo (o separando las tablas de la base de datos) podemos crear la clase de la aplicación de base de datos. Esta clase la debemos crear en dos pasos, uno preliminar para facilitar la generación de código y luego el que añada los servicios que queremos usar. Esto es así porque necesitamos generar los repositorios de forma automática antes de poder usarlos en los servicios.

Así que, para empezar, creamos lo referente a la propia base de datos:

```dart
@DriftDatabase(tables: [Cakes])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(
    name: 'app_database',
    web: DriftWebOptions(
              sqlite3Wasm: Uri.parse('sqlite3.wasm'),
              driftWorker: Uri.parse('drift_worker.js'),
            ),
  ));
  @override
  int get schemaVersion => 1;
```

La anotación `@DriftDatabase` sirve para indicarle qué tablas se deben generar en la base de datos. La base de datos extenderá de la clase _$AppDatabase, que todavía no existe porque se generará después en el archivo `app_database.g.dart`.

En el constructor, debemos indicar como mínimo el nombre de la base de datos, pero además podemos añadir las opciones para trabajar en modo web, como está en el ejemplo.

Por último, podemos indicar el número de versión del esquema, que deberíamos actualizar conforma hagamos cambios, para poder volver atrás si fuera necesario.

Una vez hecho esto, generamos los archivos necesarios mediante el comando visto anteriormente:

```sh
dart run build_runner build --delete-conflicting-outputs
```

Esto crea la clase `_$AppDatabase` y la clase `Cake` (a partir de `Cakes`).

`--delete-conflicting-outputs` borra archivos generados antiguos que pudieran dar problemas.

También se puede ejecutar el siguiente comando si se busca que la base de datos se regenere cada vez que se guarda:

```sh
dart run build_runner watch --delete-conflicting-outputs
```

**Es necesario ejecutar estos comandos cada vez que se cambie una tabla.**

## 2.4 Operaciones CRUD

Ahora ya podemos usar los repositorios y, por tanto, realizar las operaciones CRUD contra la base de datos (**C**reate, **R**ead, **U**pdate y **D**elete).

`Drift` incluye los managers, que nos permiten realizarlas de forma sencilla. Así pues, modificamos la clase `AppDatabase` y añadimos las operaciones como métodos:

```dart
//operaciones CRUD
  Future<void> addCake(String name, int yummyness) {
    return managers.cakes.create(
      (item) => item(name: name, yummyness: yummyness),
    );
  }

  Stream<List<Cake>> watchCakes() {
    return managers.cakes.watch();
  }

  Future<void> updateCake(int id, int yummyness) {
    return managers.cakes
        .filter((f) => f.id.equals(id))
        .update((item) => item(yummyness: Value(yummyness)));
  }
  Future<void> deleteCake(int id){
    return managers.cakes
      .filter((f)=>f.id.equals(id))
      .delete();
  }
```
Aquí aparece un nuevo concepto, `Stream`. Un `Stream` es como una lista de `Futures`. Almacena cero, uno o muchos datos de un tipo, y es infinita. Un Future, en cambio, una vez alcanza un dato, ya ha cumplido su cometido. Por eso, en la consulta watch (equivalente a Read) necesitamos un Stream, porque es algo que cambiará en un futuro. 

Stream significa `flujo`, y hace alusión a las corrientes de los ríos, que renuevan el agua constantemente. Además, igual que el río, sigue corriendo incluso aunque no lo observemos directamente. Es decir, funciona de forma asíncrona.

Los `Streams` se pueden escuchar. De momento, vamos a verlos en funcionamiento con la base de datos, sin entrar mucho en materia.

## 2.5 Conexión de la base de datos con la interfaz de usuario

Para observar una base de datos, vamos a crear una aplicación sencilla de tipo `Stateful` para que, cada vez que haya un cambio en la base de datos se pueda observar y se refleje en la interfaz. Obviamente, puedes usar otros métodos como `Riverpod` para tales efectos.

A continuación, el código comentado con explicaciones de cada línea, para verlo en contexto:

```dart
/* Importamos los paquetes necesarios, es decir, material y donde tenemos la base de datos */
import 'package:flutter/material.dart';
import 'database/app_database.dart';

/* Creamos el main, como ya sabemos */
void main() {
  runApp(const MaterialApp(home: CakesPage()));
}

/*La clase principal de la aplicación de pastelitos*/
class CakesPage extends StatefulWidget {
  const CakesPage({super.key});

  @override
  State<CakesPage> createState() => _CakesPageState();
}

//Clase del estado
class _CakesPageState extends State<CakesPage> {
  // Creamos una sola instancia de la base de datos para toda la pantalla.
  final AppDatabase db = AppDatabase();

  //El método dispose sirve para liberar memoria cuando se cierre la ventana
  @override
  void dispose() {
    db.close(); // Cerramos la conexión al salir
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mis tartas')),
      /*El siguiente botón nos permite añadir pasteles con el método que habíamos
      definido en AppDatabase. Como la aplicación es muy rudimentaria, siempre se añaden igual.*/

      floatingActionButton: FloatingActionButton(
        //accedemos al método de AppDatabase
        onPressed: () => db.addCake('Tarta de queso', 5),
        child: const Icon(Icons.add),
      ),
      /*
      En el body creamos un Stream con StreamBuilder que observe (READ) los pastelitos.
      Como son Streams, pero se construyen sobre la marcha, hay que usar el wrapper
      StreamBuilder
      */
      body: StreamBuilder<List<Cake>>(
        //El stream de origen, en este caso el resultado de observar los pastelitos.
        stream: db.watchCakes(),

        //igual que en los futures, snapshot es el resultado de la observación. Será una "lista".
        builder: (context, snapshot) {
          final cakes = snapshot.data ?? [];

          //un caso que se verá mientras la observación sea vacía.
          if (cakes.isEmpty) {
            return const Center(child: Text('Pulsa + para añadir una tarta'));
          }
        //usamos el widget ListView, que lo construimos a partir de su método builder 
        /*
        Un ListView es una especie de Lista, pero en su representación visual. Aunque conceptualmente sea lo mismo que una lista, el hecho de tener que añadir la representación visual hace que se requiera un Widget específico para gestionarla bien.
        */ 
          return ListView.builder(
            //el tamaño de la lista observada
            itemCount: cakes.length,
            /*
            Constructor de cada uno de los elementos de la lista.
            Va recorriendo todos los elementos de la lista con el parámetro `index`
            */
            itemBuilder: (context, index) {
              //El tipo de dato asumido será Cakes
              final cake = cakes[index];
              return ListTile(
                title: Text(cake.name),
                subtitle: Text('Puntuación: ${cake.yummyness}'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.star),
                      onPressed: () => db.updateCake(
                        cake.id,
                        (cake.yummyness % 5) + 1,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => db.deleteCake(cake.id),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
```
Ahora podemos ejecutar el programa y tendremos nuestra base de datos persistente.

Sin embargo, en modo web tenemos otra pequeña pega y es que, cada vez que se ejecuta, flutter crea un perfil temporal y al cerrar la aplicación lo borra. Esto hace que haya una base de datos distinta cada vez. Para subsanarlo, si quieres probarlo en web, tenemos que crearlo como servidor web:

```sh
flutter run -d web-server --web-port=5000
```
Si el puerto está ocupado, prueba hasta que encuentres un puerto libre. Una vez lanzado, podemos abrir cualquier navegador y conectarnos a la aplicación con la dirección `localhost`, `:` y el puerto que hayamos escogido, en este caso:

```web
http://localhost:50000/
```
> **ACTIVIDAD:** Crea una aplicación con dos ventanas, una para observar la lista de elementos y otra para añadir o editar nuevos elementos.
> 
> - Debes almacenar información sobre componentes de ordenador. Su tipo (memoria, procesador, etc), su descripción (procesador arm64, 64GB de ram, etc), su marca, su año de fabricación y su coste en euros.
> - En la primera pantalla muestra los elementos actuales, con la opción de borrarlos o editarlos. Añade un botón para crear elementos nuevos, que nos lleve a la otra pantalla.
> - En la segunda pantalla, permite añadir un nuevo elemento.
> - Esta segunda pantalla también debe servir para la edición. Puedes elegir crear una tercera igual o bien reutilizar la de creación (más profesional), teniendo en cuenta la `id` del elemento a editar.
>
> Prueba la aplicación en modo web, en modo escritorio y en modo móvil.

## 2.6 Profundizando en el conocimiento de `Drift`

Hasta aquí, hemos rozado la superficie, pero `drift` es una herramienta muy potente. A continuación, un pequeño resumen generado parcialmente con `Claude` de los aspectos a tener en cuenta a la hora de crear bases de datos con drift.

### 2.6.1 Tipos de anotación

Vamos a ver las anotaciones más usuales, usadas por build_runner para generar código:


| Anotación | Dónde se pone | Qué hace |
|---|---|---|
| `@DriftDatabase(tables: [...])` | Sobre la clase de la base de datos | Marca la clase como base de datos y lista sus tablas. También acepta `daos:` (grupos de consultas) y `views:` (vistas). |
| `@DataClassName('Nombre')` | Sobre una tabla | Cambia el nombre de la clase de datos generada. Por defecto, `Cakes` genera `Cake`, y `Categories` genera `Category`. Útil si el nombre automático no te gusta o choca con otra clase. |
| `@UseRowClass(MiClase)` | Sobre una tabla | Usa tu propia clase (por ejemplo, una con Freezed) en lugar de la generada. Es lo que hace el artículo original con `@UseRowClass(Cake)`. |
| `@TableIndex(name: 'x', columns: {#col})` | Sobre una tabla | Crea un **índice** en una o más columnas para que las búsquedas por ellas sean más rápidas. |
| `@DriftAccessor(tables: [...])` | Sobre un DAO | Marca una clase como DAO, que agrupa las consultas de unas tablas en un archivo aparte. Se registra en `@DriftDatabase(daos: [...])`. |
| `@DriftView(name: 'x')` | Sobre una vista | Define una **vista**, una consulta guardada con nombre que se comporta como una tabla de solo lectura. |

Los DAO son una forma de organizar el código cuando la base de datos crece. De momento, no los vamos a ver.

### 2.6.2 Tipos de columna

Cada tipo tiene dos partes: la clase del *getter* (`IntColumn`...) y el *constructor* que se llama (`integer()`...).

| Columna | Constructor | Tipo en Dart | Para qué sirve |
|---|---|---|---|
| `IntColumn` | `integer()` | `int` | Números enteros: ids, cantidades, puntuaciones. |
| `TextColumn` | `text()` | `String` | Cualquier texto. |
| `BoolColumn` | `boolean()` | `bool` | Verdadero/falso. SQLite lo guarda como 0 o 1. |
| `DateTimeColumn` | `dateTime()` | `DateTime` | Fechas y horas. |
| `RealColumn` | `real()` | `double` | Números decimales. |
| `BlobColumn` | `blob()` | `Uint8List` | Datos binarios (por ejemplo, una imagen pequeña). |
| `Int64Column` | `int64()` | `BigInt` | Enteros muy grandes. Solo hace falta si compilas para web y necesitas más precisión que la de `int`. |


```dart
class Products extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  RealColumn get price => real()();
  BoolColumn get inStock => boolean()();
  DateTimeColumn get createdAt => dateTime()();
}
```

### 2.6.3 Modificadores de columna

Se encadenan entre el constructor y el `()` final. Sirven para añadir las restricciones (`constraints`) que generalmente empleamos al construir las bases de datos.

| Modificador | Qué hace |
|---|---|
| `autoIncrement()` | La base de datos asigna el valor sola (1, 2, 3...) y la columna pasa a ser clave primaria. Solo para enteros. |
| `nullable()` | Permite que la columna esté vacía (`null`). **Por defecto, todas las columnas son obligatorias.** |
| `withDefault(Constant(x))` | Valor por defecto **a nivel de base de datos**, si no se indica ninguno al insertar. |
| `clientDefault(() => x)` | Valor por defecto calculado **en Dart** al insertar. Útil para valores dinámicos. |
| `unique()` | Impide valores repetidos en esa columna (un email, por ejemplo). |
| `withLength(min: 1, max: 50)` | Limita la longitud de un texto. Se comprueba al insertar. |
| `references(Tabla, #columna)` | Crea una **clave foránea**: enlaza esta columna con otra tabla, y así se relacionan. |
| `named('nombre')` | Cambia el nombre real de la columna en SQLite (por defecto se convierte a `snake_case`). |
| `check(expresión)` | Añade una condición que los valores deben cumplir. |
| `map(convertidor)` | Aplica un `TypeConverter` para guardar tipos propios (ver sección 5). |


```dart
class Tasks extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text().withLength(min: 1, max: 100)();
  TextColumn get notes => text().nullable()();
  BoolColumn get done => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  IntColumn get categoryId => integer().references(Categories, #id)();
}
```

`currentDateAndTime` es una constante de Drift que usa la fecha y hora del momento de la inserción.

## 2.6.4. Enumeraciones

Para guardar un `enum` de Dart, Drift ofrece dos formas:

| Constructor | Cómo lo guarda |
|---|---|
| `intEnum<MiEnum>()` | Guarda la **posición** del valor (0, 1, 2...). |
| `textEnum<MiEnum>()` | Guarda el **nombre** del valor (`'pending'`, `'done'`). |

```dart
enum Status { pending, inProgress, done }

class Tasks extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get status => textEnum<Status>()();
}
```

Es preferible **`textEnum`** ya que, con `intEnum`, si más adelante se reordenan o se inserta un valor en medio del enum, los datos antiguos pasan a significar otra cosa. Con `textEnum` eso no ocurre.

## 2.6.5. Sobrescrituras dentro de la tabla

Además de columnas, se pueden redefinir comportamientos de toda la tabla:

| Sobrescritura | Qué hace |
|---|---|
| `Set<Column> get primaryKey` | Define una **clave primaria compuesta** por varias columnas, en lugar de un único `id`. |
| `List<Set<Column>> get uniqueKeys` | Define combinaciones de columnas que no pueden repetirse juntas. |
| `String get tableName` | Cambia el nombre real de la tabla en SQLite. |

```dart
class Enrollments extends Table {
  IntColumn get studentId => integer()();
  IntColumn get courseId => integer()();

  @override
  Set<Column> get primaryKey => {studentId, courseId};
}
```

### 2.6.6. Tipos útiles que no son columnas

Aparecen constantemente al hacer consultas:

| Tipo | Qué es |
|---|---|
| `Value<T>` | Envuelve un valor para decir "pon exactamente esto". Es lo que se usa en el `update`: `Value(yummyness)`. Sirve para distinguir "no tocar este campo" de "ponerlo a este valor". |
| `Value.absent()` | Indica explícitamente que no se toca el campo. |
| `Constant(x)` | Un valor fijo dentro de una expresión SQL, como en `withDefault`. |
| `XxxCompanion` | Clase generada automáticamente (por ejemplo, `CakesCompanion`) para insertar o actualizar filas usando la API clásica en vez de los managers. |
| `TypeConverter<Dart, Sql>` | Convierte un tipo propio (una lista, un objeto) a algo que SQLite entienda, por ejemplo texto en JSON. Se aplica con `.map(...)`. |

**Ejemplo con `Companion`:**

```dart
// Insertar con la API clásica (alternativa a managers)
await into(cakes).insert(
  CakesCompanion.insert(name: 'Brownie', yummyness: 4),
);
```

`CakesCompanion.insert(...)` **exige** los campos obligatorios, mientras que `CakesCompanion(...)` los deja todos opcionales (útil para actualizaciones parciales).

## 2.7 Mapeo relacional en Drift

Hasta ahora, hemos visto como usar `drift` para tablas únicas, pero lo cierto es que podemos relacionar unas tablas con otras. `drift` no es un ORM completo, como sí lo puede ser `Hibernate` (el usado en Java Spring), pero sí permite una aproximación.

El primer paso, es declarar la relación. Por ejemplo, aquí:

```dart
class Categories extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
}

class Tasks extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  IntColumn get category => integer().references(Categories, #id)();
}
```

Una tarea (TASK) solo tiene una categoría (CATEGORY), pero una categoría puede tener muchas tablas. Usamos `references` para construir la referencia, tal y como haríamos en el modelo relacional o en SQL con `foreign key references`.

Hecho esto, podemos hacer ya referencias cruzadas como aquí:
```dart
final tareas = await managers.tasks
    .filter((f) => f.category.name.equals('Trabajo'))
    .get();
```

Como podemos ver, el manager de tasks puede entrar en la tabla category y filtrar por su columna `name`.

Sin embargo, las claves foráneas no se aplican por defecto en SQLite. Para que la base de datos impida, por ejemplo, borrar una categoría que aún tiene tareas, hay que activarlas explícitamente en la base de datos (`app_database.dart`):

```dart
@override
MigrationStrategy get migration => MigrationStrategy(
      beforeOpen: (details) async {
        await customStatement('PRAGMA foreign_keys = ON');
      },
    );
```
`PRAGMA foreign_keys = ON` es un comando de SQLite que activa la comprobación. Sin él, references es solo documentación.

> **ACTIVIDAD DE AMPLIACIÓN (+1 punto al RA):** 
> Crea una aplicación con las siguientes características
> 
> - Una página índice para elegir cada una de las entidades.
> - Una tabla de filtros que te permita buscar con algunos criterios (que tenga cruzamiento de tablas con claves foráneas).
> - Una página por cada entidad, que liste cada una de ellas, te permita borrarlas, editarlas o añadir nuevas. Para añadir o editar una entidad, debe aparecer una página extra, preferiblemente un diálogo, con los campos necesarios.
> - Una página para las consultas que se mencionan más adelante
> 
> Tenemos la base de datos de una revista. En la revista se guardan los autores (nif único, nombre, edad, teléfono y salario mensual), los artículos (nombre, descripción, fecha de publicación, contenido en texto), las categorías de artículos(nombre, descripción) y los números de la revista(título, fecha de lanzamiento).
> 
> Un artículo ser individual o colaborativo. Si es individual, está escrito por un autor. Si es colaborativo, puede estar escrito por varios autores. Los autores pueden escribir muchos artículos o ninguno.
> 
> Los artículos tienen una categoría, pero las categorías pueden tener muchos artículos (aunque puede haber categorías sin artículos).
> 
> Un número de una revista contiene varios artículos.
> 
> Necesitamos comprobar que los teléfonos sean correctos, que los salarios sean números mayores que el salario mínimo interprofesional (1200, por simplificar) y que ningún atributo de las entidades esté vacío.
> 
> Debemos poder consultar la siguiente información:
- Artículos en los que un autor ha participado.
- Artículos pertenecientes a una categoría.
- Autores que han participado en un número concreto.
> 
> Inserta la información necesaria para poder hacer estas comprobaciones.
> 
> Puedes modificar cualquier cosa de la aplicación que creas conveniente, siempre que respetes el objetivo (probar las claves ajenas, la consulta de datos, etc.)
> 
> **Documenta el proceso de creación de la aplicación.**
