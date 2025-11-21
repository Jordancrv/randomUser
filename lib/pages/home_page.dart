import 'package:flutter/material.dart';
import '../services/random_user_service.dart';
import '../models/random_user.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final servicio = RandomUserService();
  late Future<RandomUser> futureUsuario;

  @override
  void initState() {
    super.initState();
    futureUsuario = servicio.obtenerUsuario();
  }

  Future<void> recargarUsuario() async {
    setState(() {
      futureUsuario = servicio.obtenerUsuario();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Random User")),

      floatingActionButton: FloatingActionButton(
        onPressed: recargarUsuario,
        child: const Icon(Icons.refresh),
      ),

      body: FutureBuilder<RandomUser>(
        future: futureUsuario,
        builder: (context, snapshot) {

          // Loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // Error
          if (snapshot.hasError) {
            return Center(
              child: Text(
                "Error al cargar usuario",
                style: TextStyle(fontSize: 18, color: Colors.red),
              ),
            );
          }

          // Data disponible
          final usuario = snapshot.data!;

          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.network(usuario.imagen, width: 150),
                const SizedBox(height: 20),
                Text(usuario.nombre, style: const TextStyle(fontSize: 22)),
                Text(usuario.email, style: const TextStyle(fontSize: 16)),
              ],
            ),
          );
        },
      ),
    );
  }
}
