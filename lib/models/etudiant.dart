class Etudiant {

  String prenom;
  String nom;
  int matricule;
  double _moyenne = 0;
  double note;


  // Constructeur nommé
  Etudiant({
    required this.prenom,
    required this.nom,
    required this.matricule,
    required this.note,
  });


  // Getter
  double get moyenne {
    return _moyenne;
  }


  // Setter
  set moyenne(double x) {
    if (x >= 0 && x <= 20) {
      _moyenne = x;
    } else {
      print("La moyenne doit être comprise entre 0 et 20.");
    }
  }


  @override
  String toString() {
    return "Matricule: $matricule, Nom: $nom, Prenom: $prenom, Moyenne: $_moyenne, Note: $note";
  }


  static Etudiant fromMap(Map<String, dynamic> et) {

    return Etudiant(
      prenom: et["prenom"],
      nom: et["nom"],
      matricule: et["matricule"],
      note: et["note"],
    );

  }

}