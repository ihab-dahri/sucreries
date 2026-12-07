import Foundation

struct Order {
    var selectedBaseId: Int = 0 {
        didSet {
            
            if selectedBaseId != 0 {
                isKingSize = false
            }
            if selectedBaseId == 2 {
                selectedSupplementIds.removeAll()
                if selectedToppingId == 13 {
                    
                    selectedToppingId = 10
                    
                }
            }
        }
    }
    var isKingSize: Bool = false
    var churrosCount: Int = 5
    var selectedToppingId: Int = 10
    var selectedSupplementIds: Set<Int> = []
    var comment: String = ""
}
