import SwiftUI

struct ExtraRowView: View {
    let extra: Sweet
    @Binding var order: Order
    
    // Règle métier : Extras indisponibles si Churros (id: 2) sélectionné
    var isEnabled: Bool {
        order.selectedBaseId != 2
    }
    
    var isSelected: Bool {
        order.selectedSupplementIds.contains(extra.id)
    }
    
    var body: some View {
        HStack {
            Image(systemName: isSelected ? "checkmark.square.fill" : "square")
                .foregroundColor(isEnabled ? (isSelected ? .purple : .gray) : .gray.opacity(0.4))
                .font(.title3)
            
            Text(extra.name)
                .foregroundColor(isEnabled ? .primary : .gray.opacity(0.5))
            
            Spacer()
            
            Text(String(format: "€ %.2f", extra.price))
                .foregroundColor(isEnabled ? .primary : .gray.opacity(0.5))
        }
        .contentShape(Rectangle())
        .onTapGesture {
            guard isEnabled else { return }
            if isSelected {
                order.selectedSupplementIds.remove(extra.id)
            } else {
                order.selectedSupplementIds.insert(extra.id)
            }
        }
    }
}
