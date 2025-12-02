import 'package:flutter/material.dart';
import '../../domain/entities/person_entity.dart';

class PersonDetailPage extends StatelessWidget {
  final PersonEntity person;

  PersonDetailPage(this.person);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple.shade900, Colors.deepPurple.shade400],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            // Botón de retorno
            Padding(
              padding: const EdgeInsets.only(top: 20, left: 20, right: 20),
              child: Align(
                alignment: Alignment.topLeft,
                child: ElevatedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back),
                  label: const Text("Back"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.deepPurple.shade900,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Center(
                child: Hero(
                  tag: person.id,
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(22),
                    ),
                    elevation: 14,
                    child: Padding(
                      padding: const EdgeInsets.all(22),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(person.name,
                              style: const TextStyle(
                                  fontSize: 28, fontWeight: FontWeight.bold)),
                          const Divider(),
                          Text("Gender: ${person.gender}", style: const TextStyle(fontSize: 18)),
                          Text("Age: ${person.age}", style: const TextStyle(fontSize: 18)),
                          Text("Eye color: ${person.eyeColor}", style: const TextStyle(fontSize: 18)),
                          Text("Hair color: ${person.hairColor}", style: const TextStyle(fontSize: 18)),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
