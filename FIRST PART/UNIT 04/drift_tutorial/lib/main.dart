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


