import 'package:flutter/material.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TareasScreen(),
    );
  }
}

class ContadorScreen extends StatefulWidget {
  const ContadorScreen({super.key});

  @override
  State<ContadorScreen> createState() => _ContadorScreenState();
}

class _ContadorScreenState extends State<ContadorScreen> {

  int contador = 0;
  void aumnetar(){
    setState(() {
      contador++;
    });
  }

  void disminuir(){
    setState(() {
      contador--;
    });
  }

  void reiniciar(){
    setState(() {
      contador = 0;
    });
  }

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Contador basico'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('$contador', style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),),
            SizedBox(height: 25,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: aumnetar, child: Text('+')),
                ElevatedButton(onPressed: disminuir, child: Text('-')),
              ],
            ),
            SizedBox(height: 25,),
            ElevatedButton(
              onPressed: (){
                reiniciar();
              },
              child: Text('Reiniciar')),
          ],
        )
      ),
    );
  }
}

class MensajeSreen extends StatefulWidget {
  const MensajeSreen({super.key});

  @override
  State<MensajeSreen> createState() => _MensajeSreenState();
}

class _MensajeSreenState extends State<MensajeSreen> {
  String mensaje = 'presiona aquí';

  void cambiarMensaje(){
    setState(() {
      mensaje = 'Ya cambiaste el mensaje 😀';
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Cmabiar mensaje'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(mensaje, style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),),
            SizedBox(height: 25,),
            ElevatedButton(
              onPressed: (){
                cambiarMensaje();},
              child: Text('Cambiar mensaje')
            )
          ],
        ),
      )
    );
  }
}

class ColorScreen extends StatefulWidget {
  const ColorScreen({super.key});

  @override
  State<ColorScreen> createState() => _ColorScreenState();
}

class _ColorScreenState extends State<ColorScreen> {
  Color colorCaja = Colors.blue;
  String colorNombre = 'Azul';
  
  void cambiarARojo(){
    setState(() {
      colorCaja = Colors.red;
      colorNombre = 'Rojo';
    });
  }

   void cambiarAMorado(){
    setState(() {
      colorCaja = Colors.purple;
      colorNombre = 'Morado';
      },
    );
  }

   void cambiarAVerde(){
    setState(() {
      colorCaja = Colors.green;
      colorNombre = 'Verde';
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Cambiar color de caja"),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              color: colorCaja,
              borderRadius: BorderRadius.circular(20)
            ),
          ),
          SizedBox(height: 20,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(onPressed: cambiarARojo, child: Text('Rojo')),
              SizedBox(width: 10,),
              ElevatedButton(onPressed: cambiarAMorado, child: Text('Morado')),
              SizedBox(width: 10,),
              ElevatedButton(onPressed: cambiarAVerde, child: Text('Verde')),
            ],
          ),
          SizedBox(height: 20,),
          Text(colorNombre, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),),
        ],
        ),
      ),
    );
  }
}


class NombreScreen extends StatefulWidget {
  const NombreScreen({super.key});

  @override
  State<NombreScreen> createState() => _NombreScreenState();
}

class _NombreScreenState extends State<NombreScreen> {
  final  TextEditingController nombreController = TextEditingController();

  String saludo = "Escribe tu nombre";

  void mostrarSaludo(){
    setState((){
      saludo = "Hola ${nombreController.text}";
    },
    );
  }

  @override
  void dispose(){
    nombreController.dispose();
    super.dispose();

  }

  @override
  Widget build(
    BuildContext context
    ) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Capturar nombre"),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              TextField(
                controller: nombreController,
                decoration: InputDecoration(
                  labelText: "Nombre",
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder() 
                ),
              ),
              SizedBox(height: 20,),
              ElevatedButton(
                onPressed: (){
                  mostrarSaludo();
                }, 
                child: Text("saludar")
              ),
              SizedBox(height: 20,),
              Text(saludo, style: TextStyle(fontSize: 24, fontWeight: 
              FontWeight.bold),),
            ],
          ),
        ),
      ),
    );
  }
}

//Ejercicio 1 
class AsistenciaScreen extends StatefulWidget {
  const AsistenciaScreen({super.key});

  @override
  State<AsistenciaScreen> createState() => _AsistenciaScreenState();
}

class _AsistenciaScreenState extends State<AsistenciaScreen> {
  int asistentes = 0;

  
  void ingresoPersona() {
    setState(() {
      asistentes++; 
    });
  }

  
  void salioPersona() {
    if (asistentes > 0) { 
      setState(() {
        asistentes--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registro de Asistencia'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              
              const Text(
                'Conferencia de Software ADSO',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 30),
              
              
              const Text(
                'Número actual de asistentes:',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
              
              
              Text(
                '$asistentes',
                style: const TextStyle(
                  fontSize: 80,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              
              const SizedBox(height: 30),
              
    
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
             
                  ElevatedButton.icon(
                    onPressed: salioPersona,
                    icon: const Icon(Icons.remove),
                    label: const Text('Salió persona'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                    ),
                  ),
                  
                  const SizedBox(width: 15),
                  
                
                  ElevatedButton.icon(
                    onPressed: ingresoPersona,
                    icon: const Icon(Icons.add),
                    label: const Text('Ingresó persona'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
//Ejercicio 2

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ColorFondoScreen(),
    );
  }


class ColorFondoScreen extends StatefulWidget {
  const ColorFondoScreen({super.key});

  @override
  State<ColorFondoScreen> createState() => _ColorFondoScreenState();
}

class _ColorFondoScreenState extends State<ColorFondoScreen> {

  Color colorFondo = Colors.grey[200]!;


  void cambiarAAzul() {
    setState(() {
      colorFondo = Colors.blue;
    });
  }

  void cambiarAVerde() {
    setState(() {
      colorFondo = Colors.green;
    });
  }

  void cambiarANaranja() {
    setState(() {
      colorFondo = Colors.orange;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Selector de Color de Fondo'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
   
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 300), 
        color: colorFondo,
        width: double.infinity,
        height: double.infinity,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
    
                const Text(
                  'Presiona un botón para cambiar el color de fondo',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),
                
                const SizedBox(height: 40),
             
                Column(
                  children: [
                    // Botón Azul
                    ElevatedButton(
                      onPressed: cambiarAAzul,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(200, 45),
                      ),
                      child: const Text('Azul'),
                    ),
                    
                    const SizedBox(height: 12),
                    
                   
                    ElevatedButton(
                      onPressed: cambiarAVerde,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(200, 45),
                      ),
                      child: const Text('Verde'),
                    ),
                    
                    const SizedBox(height: 12),
                    
                    
                    ElevatedButton(
                      onPressed: cambiarANaranja,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(200, 45),
                      ),
                      child: const Text('Naranja'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

//Ejercicio 3

  @override
  Widget buildd(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TareasScreen(),
    );
  }

class TareasScreen extends StatefulWidget {
  const TareasScreen({super.key});

  @override
  State<TareasScreen> createState() => _TareasScreenState();
}

class _TareasScreenState extends State<TareasScreen> {
 
  final TextEditingController _tareaController = TextEditingController();
  
 
  final List<String> _listaTareas = [];

  
  void _agregarTarea() {
    String texto = _tareaController.text.trim();

   
    if (texto.isNotEmpty) {
      setState(() {
        _listaTareas.add(texto); 
        _tareaController.clear(); 
      });
    }
  }

  @override
  void dispose() {
    
    _tareaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registro de Tareas'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
       
            TextField(
              controller: _tareaController,
              decoration: const InputDecoration(
                labelText: 'Nueva tarea',
                hintText: 'Ej: Comprar materiales',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            
            
            ElevatedButton(
              onPressed: _agregarTarea,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text('Agregar Tarea'),
            ),
            
            const SizedBox(height: 25),
            const Divider(),
            
         
            Expanded(
              child: _listaTareas.isEmpty
                  ? const Center(child: Text('No hay tareas pendientes'))
                  : ListView.builder(
                      itemCount: _listaTareas.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          leading: const Icon(Icons.check_circle_outline, color: Colors.indigo),
                          title: Text(_listaTareas[index]), 
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

//Ejercicio 4

  @override
  Widget bbuild(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TemperaturaScreen(),
    );
  }


class TemperaturaScreen extends StatefulWidget {
  const TemperaturaScreen({super.key});

  @override
  State<TemperaturaScreen> createState() => _TemperaturaScreenState();
}

class _TemperaturaScreenState extends State<TemperaturaScreen> {

  int temperatura = 20;

  
  void aumentarTemperatura() {
    setState(() {
      temperatura++;
    });
  }

  
  void disminuirTemperatura() {
    setState(() {
      temperatura--;
    });
  }


  String obtenerMensaje() {
    if (temperatura < 18) {
      return 'Frío'; 
    } else if (temperatura >= 18 && temperatura <= 25) {
      return 'Agradable';
    } else {
      return 'Caluroso'; 
    }
  }

  Color obtenerColorMensaje() {
    if (temperatura < 18) {
      return Colors.blue;
    } else if (temperatura >= 18 && temperatura <= 25) {
      return Colors.green;
    } else {
      return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Simulador de Temperatura'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              
              const Text(
                'Temperatura de la Habitación',
                style: TextStyle(fontSize: 20, color: Colors.grey),
              ),
              const SizedBox(height: 10),

              Text(
                '$temperatura°C',
                style: const TextStyle(
                  fontSize: 70,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),

              
              Text(
                obtenerMensaje(),
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: obtenerColorMensaje(),
                ),
              ),
              const SizedBox(height: 40),

              
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Botón -
                  ElevatedButton(
                    onPressed: disminuirTemperatura,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    ),
                    child: const Text('-', style: TextStyle(fontSize: 24)),
                  ),
                  const SizedBox(width: 20),
                  
                
                  ElevatedButton(
                    onPressed: aumentarTemperatura,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    ),
                    child: const Text('+', style: TextStyle(fontSize: 24)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

//Ejercico 5


  @override
  Widget buiild(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PeliculasScreen(),
    );
  }


class PeliculasScreen extends StatefulWidget {
  const PeliculasScreen({super.key});

  @override
  State<PeliculasScreen> createState() => _PeliculasScreenState();
}

class _PeliculasScreenState extends State<PeliculasScreen> {

  final List<Map<String, dynamic>> peliculas = [
    {'nombre': 'Avatar', 'esFavorito': false},
    {'nombre': 'Interestelar', 'esFavorito': false},
    {'nombre': 'Titanic', 'esFavorito': false},
    {'nombre': 'Minecraft Movie', 'esFavorito': false},
    {'nombre': 'Deadpool', 'esFavorito': false},
  ];

 
  void alternarFavorito(int index) {
    setState(() {

      peliculas[index]['esFavorito'] = !peliculas[index]['esFavorito'];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Películas Favoritas'),
        backgroundColor: Colors.redAccent,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: ListView.builder(
          itemCount: peliculas.length,
          itemBuilder: (context, index) {
        
            final pelicula = peliculas[index];
            final String nombre = pelicula['nombre'];
            final bool esFavorito = pelicula['esFavorito'];

            return Card(
              elevation: 3,
              margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 5),
              child: ListTile(
      
                leading: const Icon(Icons.movie, color: Colors.grey),
                
                
                title: Text(
                  nombre,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                
                
                trailing: IconButton(
                  icon: Icon(
                    esFavorito ? Icons.favorite : Icons.favorite_border,
                    color: esFavorito ? Colors.red : Colors.grey,
                  ),
                  onPressed: () => alternarFavorito(index), 
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}