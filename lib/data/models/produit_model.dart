class ProduitModel {
  final String id;
  final String nom;
  final int prix;
  final String? imageUrl;

  ProduitModel({
    required this.id,
    required this.nom,
    required this.prix,
    this.imageUrl,
  });

  Map<String, dynamic> toMap() => {
    "id": id,
    "nom": nom,
    "prix": prix,
    "imageUrl": imageUrl,
  };

  factory ProduitModel.fromMap(Map<String, dynamic> map) {
    return ProduitModel(
      id: map["id"],
      nom: map["nom"],
      prix: map["prix"],
      imageUrl: map["imageUrl"],
    );
  }
}
