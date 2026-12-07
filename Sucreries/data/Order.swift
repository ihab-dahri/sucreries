import Foundation

struct Order {
    var selectedBaseId: Int = 0          // 0 = Pancake par défaut
    var isKingSize: Bool = false         // Uniquement si Pancake
    var churrosCount: Int = 5            // 5, 10 ou 15 si Churros
    var selectedToppingId: Int = 10      // 10 = None par défaut
    var selectedSupplementIds: Set<Int> = []
    var comment: String = ""
}
