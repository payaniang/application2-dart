/// États possibles d'un écran piloté par un ViewModel.
/// Permet à la View de savoir précisément quoi afficher
/// (spinner, liste, message d'erreur...) sans logique métier.
enum ViewState { initial, loading, loaded, error }
