import SwiftUI

struct ToppingRowView: View {
    let topping: Sweet
    @Binding var order: Order
    
    // Règle métier : Marmelade (id: 13) indisponible si Churros (id: 2) sélectionné
    var isEnabled: Bool {
        !(order.selectedBaseId == 2 && topping.id == 13)
    }
    
    var isSelected: Bool {
        order.selectedToppingId == topping.id
    }
    
    var body: some View {
        HStack {
            Image(systemName: isSelected ? "largecircle.fill.circle" : "circle")
                .foregroundColor(isEnabled ? (isSelected ? .purple : .gray) : .gray.opacity(0.4))
                .font(.title3)
            
            Text(topping.name)
                .foregroundColor(isEnabled ? .primary : .gray.opacity(0.5))
            
            Spacer()
            
            Text(topping.price == 0 ? "free" : String(format: "€ %.2f", topping.price))
                .foregroundColor(isEnabled ? .primary : .gray.opacity(0.5))
        }
        .contentShape(Rectangle())
        .onTapGesture {
            if isEnabled {
                order.selectedToppingId = topping.id
            }
        }
    }
}
