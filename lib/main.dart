import 'package:flutter/material.dart';

void main() {
  runApp(const App());
}

class App extends StatelessWidget{
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomePage(),
    );
  }

}

// ===== MODEL =====
class Etudiant{
  String nom;
  List<double> notes;
  
  Etudiant(this.nom, this.notes);
  
  double moyenne() {
    return notes.reduce((a, b) => a + b) / notes.length;
  }

  String statut() {
    return moyenne() >= 10 ? "Admis" : "Ajourné";
  }
}

// ===== SERVICE =====
class EtudiantService {
  List<Etudiant> etudiants = [];

  void ajouter(Etudiant e) {
    if (e.notes.isEmpty) {
      throw Exception("Notes invalides");
    }
    etudiants.add(e);
  }
}

// ===== UI =====
class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final service = EtudiantService();
  void ajouterEtudiant() {
    try {
      service.ajouter(
        Etudiant("Etudiant ${service.etudiants.length}", [12, 14, 10])
      );

      setState(() {

      });
    } catch (e){
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Erreur : $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("TP Module 3")),
      body: ListView.builder(
        itemCount: service.etudiants.length,
        itemBuilder: (context, i) {
          final e = service.etudiants[i];
          return ListTile(
            title: Text(e.nom),
            subtitle: Text(
              "Moyenne: ${e.moyenne().toStringAsFixed(2)} - ${e.statut()}",
            ),
            trailing: Icon(
              e.statut() == "Admis" ? Icons.check : Icons.close,
              color: e.statut() == "Admis" ? Colors.green : Colors.red,
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: ajouterEtudiant,
        child: Icon(Icons.add),
      ),
    );
  }


}