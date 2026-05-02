import 'package:flutter/material.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'dart:math' as math;

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(), // Tema oscuro
      home: const CompassScreen(),
    );
  }
}

class CompassScreen extends StatefulWidget {
  const CompassScreen({super.key});

  @override
  State<CompassScreen> createState() => _CompassScreenState();
}

class _CompassScreenState extends State<CompassScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Sensor Compass'),
        centerTitle: true,
      ),
      body: StreamBuilder<CompassEvent>(
        // Escucha constante del magnetómetro
        stream: FlutterCompass.events,
        builder: (context, snapshot) {
          if (snapshot.hasError) return const Center(child: Text('Error de sensor'));
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

          double? direction = snapshot.data!.heading;

          // Si el sensor no existe en el dispositivo (ej. un emulador)
          if (direction == null) return const Center(child: Text('Dispositivo sin sensores'));

          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "${direction.toInt()}°",
                  style: const TextStyle(fontSize: 60, fontWeight: FontWeight.bold, color: Colors.redAccent),
                ),
                const SizedBox(height: 50),
                // Transform.rotate es el que hace la magia visual
                Transform.rotate(
                  angle: (direction * (math.pi / 180) * -1), // Convierte grados a radianes
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Círculo de la brújula
                      Container(
                        width: 300,
                        height: 300,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white24, width: 2),
                        ),
                      ),
                      // Aguja del Norte
                      const Icon(Icons.navigation, size: 200, color: Colors.red),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}