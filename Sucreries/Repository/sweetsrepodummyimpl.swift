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
    
    @Published var order = Order() 
    
    
    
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
    func getSelectedBase() -> Sweet? {
            sweets.first { $0.id == order.selectedBaseId }
        }
        
       
        func getSummaryDescription() -> String {
            guard let base = getSelectedBase() else { return "" }
            
            var title = ""
            if order.selectedBaseId == 2 { // Churros
                title = "\(order.churrosCount) churros"
            } else {
                title = base.name
                if order.selectedBaseId == 0 && order.isKingSize {
                    title += " king size"
                }
            }
            
            var additions: [String] = []
            if let topping = sweets.first(where: { $0.id == order.selectedToppingId }), topping.id != 10 {
                additions.append(topping.name.lowercased())
            }
            if order.selectedBaseId != 2 {
                let selectedSupps = getSupplements().filter { order.selectedSupplementIds.contains($0.id) }
                additions.append(contentsOf: selectedSupps.map { $0.name.lowercased() })
            }
            
            if additions.isEmpty {
                return title
            } else {
                return "\(title) with \(additions.joined(separator: ", "))"
            }
        }
        
        
        func getEmailBody() -> String {
            guard let base = getSelectedBase() else { return "" }
            
            let sweetLine: String
            if order.selectedBaseId == 2 {
                sweetLine = "churros: \(order.churrosCount)"
            } else if order.selectedBaseId == 0 {
                sweetLine = order.isKingSize ? "pancake: king size" : "pancake: normal"
            } else {
                sweetLine = base.name.lowercased()
            }
            
            let toppingName = sweets.first(where: { $0.id == order.selectedToppingId })?.name.lowercased() ?? "none"
            
            let extrasLine: String
            if order.selectedBaseId == 2 || order.selectedSupplementIds.isEmpty {
                extrasLine = "none"
            } else {
                let selectedSupps = getSupplements().filter { order.selectedSupplementIds.contains($0.id) }
                extrasLine = selectedSupps.map { $0.name.lowercased() }.joined(separator: ", ")
            }
            
            return """
            My order:
            \(sweetLine)
            topping: \(toppingName)
            extras: \(extrasLine)
            My comment:
            \(order.comment)
            """
        }
}
