// Adi Nair

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Digital Pet App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const PetHomePage(),
    );
  }
}

class PetHomePage extends StatefulWidget {
  const PetHomePage({super.key});

  @override
  State<PetHomePage> createState() => _PetHomePageState();
}

class _PetHomePageState extends State<PetHomePage> {
  int happinessLevel = 50;
  int hungerLevel = 50;
  String petName = "My Pet";
  final TextEditingController _nameController = TextEditingController();

  Color get petColor {
    if (happinessLevel > 70) return Colors.green;
    if (happinessLevel >= 30) return Colors.yellow;
    return Colors.red;
  }

  void feedPet() {
    setState(() {
      hungerLevel = (hungerLevel - 10).clamp(0, 100);
      happinessLevel = (happinessLevel + 5).clamp(0, 100);
    });
  }

  void playWithPet() {
    setState(() {
      happinessLevel = (happinessLevel + 10).clamp(0, 100);
      hungerLevel = (hungerLevel + 5).clamp(0, 100);
    });
  }

  void updatePetName() {
    setState(() {
      if (_nameController.text.isNotEmpty) {
        petName = _nameController.text;
        _nameController.clear();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('$petName App')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: petColor,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.pets, size: 80, color: Colors.white),
            ),
            const SizedBox(height: 20),
            Text('Happiness: $happinessLevel'),
            Text('Hunger: $hungerLevel'),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: feedPet, child: const Text("Feed")),
                const SizedBox(width: 10),
                ElevatedButton(onPressed: playWithPet, child: const Text("Play")),
              ],
            ),
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 50),
              child: TextField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: "Enter Pet Name",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(onPressed: updatePetName, child: const Text("Save Name")),
          ],
        ),
      ),
    );
  }
}
