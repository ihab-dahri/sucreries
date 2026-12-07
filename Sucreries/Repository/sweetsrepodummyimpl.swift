import Foundation
import Combine

class SweetsRepoDummyImpl: SweetsRepository {
    
    @Published var sweets = [
        
        Sweet(id: 0, name: "Pancake", price: 2.95, type: .base),
        Sweet(id: 1, name: "Waffle", price: 3.50, type: .base),
        Sweet(id: 2, name: "Churros", price: 3.00, type: .base),
        
        
        Sweet(id: 10, name: "None", price: 0.00, type: .topping),
        Sweet(id: 11, name: "Sugar", price: 0.50, type: .topping),
        Sweet(id: 12, name: "Chocolate", price: 2.00, type: .topping),
        Sweet(id: 13, name: "Marmelade", price: 1.50, type: .topping),
        
        
        Sweet(id: 20, name: "Whipped cream", price: 0.95, type: .supplement),
        Sweet(id: 21, name: "Hazelnuts", price: 1.30, type: .supplement)
    ]
    
    @Published var order = Order() {
        didSet {
            
            if order.selectedBaseId != 0 {
                order.isKingSize = false
            }
            if order.selectedBaseId == 2 {
                
                order.selectedSupplementIds.removeAll()
                if order.selectedToppingId == 13 {
                    
                    order.selectedToppingId = 10
                    
                }
            }
        }
    }
    
    func getBases() -> [Sweet] {
        sweets.filter { $0.type == .base }
    }
    
    func getToppings() -> [Sweet] {
        sweets.filter { $0.type == .topping }
    }
    
    func getSupplements() -> [Sweet] {
        sweets.filter { $0.type == .supplement }
    }
    
    func getTotalPrice() -> Double {
        var total = 0.0
        
        
        if order.selectedBaseId == 2 {
            switch order.churrosCount {
            case 5: total += 3.00
            case 10: total += 5.50
            case 15: total += 7.50
            default: total += 3.00
            }
        } else if let base = sweets.first(where: { $0.id == order.selectedBaseId }) {
            total += base.price
            if order.selectedBaseId == 0 && order.isKingSize {
                total += 1.00
            }
        }
        
        
        if let topping = sweets.first(where: { $0.id == order.selectedToppingId }) {
            if !(order.selectedBaseId == 2 && topping.id == 13) {
                total += topping.price
            }
        }
        
       
        if order.selectedBaseId != 2 {
            for suppId in order.selectedSupplementIds {
                if let supp = sweets.first(where: { $0.id == suppId }) {
                    total += supp.price
                }
            }
        }
        
        return total
    }
}
