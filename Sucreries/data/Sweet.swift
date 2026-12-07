import Foundation

enum ProductType {
    case base
    case topping
    case supplement  
}

struct Sweet: Identifiable {
    let id: Int
    var name: String
    var price: Double
    var type: ProductType
}
