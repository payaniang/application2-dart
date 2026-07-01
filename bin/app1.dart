import 'package:app1/models/etudiant.dart';

void main() {
  print("Salut le monde !");

  Etudiant e = Etudiant(
    matricule: 2005,
    prenom: "Aida",
    nom: "Ndoye",
    note: 15.5,
  );

  print(e.prenom);
  print(e.nom);
  print(e.matricule);
  print(e.moyenne);

  print("-" * 100);

  print("${e.prenom} ${e.nom} ${e.matricule} ${e.moyenne}");

  const annee = 2026;
  print("Année est : $annee");

  print("-" * 100);

  e.moyenne = 18.5;

  print(e.moyenne);

  print(e.toString());

  print("-" * 100);

  print(e);

  Map<String, dynamic> etudiant = {
    "prenom": "Aida",
    "nom": "Ndoye",
    "matricule": 2005,
    "moyenne": 18.5,
    "note": 15.5,
  };

  print("-" * 100);

  print("Affichage de map");

  print(etudiant["prenom"]);
  print(etudiant["nom"]);
  print(etudiant["matricule"]);
  print(etudiant["moyenne"]);
  print(etudiant["note"]);

  Etudiant e2 = Etudiant(
    prenom: etudiant["prenom"],
    nom: etudiant["nom"],
    matricule: etudiant["matricule"],
    note: etudiant["note"],
  );

  print(e2.toString());

  print("|" * 100);

  print("La methode fromMap");

  Etudiant e3 = Etudiant.fromMap(etudiant);

  e3.moyenne = 19;

  print(e3.toString());

  List<Map<String, dynamic>> etudiants = [
    {
      "prenom": "Aida",
      "nom": "Ndoye",
      "matricule": 2005,
      "moyenne": 18.5,
      "note": 15.5,
    },

    {
      "prenom": "Moussa",
      "nom": "Diop",
      "matricule": 2006,
      "moyenne": 17.5,
      "note": 14.5,
    },

    {
      "prenom": "Fatou",
      "nom": "Sarr",
      "matricule": 2007,
      "moyenne": 16.5,
      "note": 13.5,
    },
  ];

  print("|" * 100);

  print("UTILISATION DE FOREACH");

  etudiants.forEach((element) {
    print(Etudiant.fromMap(element).toString());
  });

  print("|" * 100);

  print("UTILISATION DE FOR IN");

  for (var element in etudiants) {
    print(Etudiant.fromMap(element).toString());
  }
}