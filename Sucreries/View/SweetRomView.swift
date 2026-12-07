import SwiftUI

struct SweetRowView: View {
    let sweet: Sweet
    @Binding var order: Order
    
    var isSelected: Bool {
        order.selectedBaseId == sweet.id
    }
    
    var body: some View {
        HStack(spacing: 12) {
            // Bouton radio
            Image(systemName: isSelected ? "largecircle.fill.circle" : "circle")
                .foregroundColor(isSelected ? .purple : .gray)
                .font(.title3)
            
            // Image de la sucrerie
            Image(sweet.name.lowercased())
                .resizable()
                .scaledToFit()
                .frame(width: 40, height: 35)
            
            // Nom (Pancake, Waffle, Churros)
            Text(sweet.name)
                .font(.body)
            
            // Options spécifiques selon le produit
            if sweet.id == 0 { // Pancake -> Toggle king size
                Toggle("king size", isOn: $order.isKingSize)
                    .disabled(!isSelected)
                    .foregroundColor(isSelected ? .primary : .gray)
                    .padding(.leading, 8)
            } else if sweet.id == 2 { // Churros -> Boutons - / + et compteur
                Spacer()
                HStack(spacing: 8) {
                    Button("-") {
                        if order.churrosCount > 5 {
                            order.churrosCount -= 5
                        }
                    }
                    .buttonStyle(.bordered)
                    .disabled(!isSelected || order.churrosCount <= 5)
                    
                    Button("+") {
                        if order.churrosCount < 15 {
                            order.churrosCount += 5
                        }
                    }
                    .buttonStyle(.bordered)
                    .disabled(!isSelected || order.churrosCount >= 15)
                    
                    Text("\(order.churrosCount)")
                        .frame(width: 24, alignment: .trailing)
                        .foregroundColor(isSelected ? .primary : .gray)
                }
            } else {
                Spacer()
            }
        }
        .contentShape(Rectangle())
        .onTapGesture {
            order.selectedBaseId = sweet.id
        }
    }
}
