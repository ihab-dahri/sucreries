import SwiftUI

struct OrderView: View {
    @StateObject var repository = Injector.sweetsRepository
    @State private var navigateToSummary = false
    
    // Calcul du prix uniquement pour la section "Your sweet" (affiché en haut à droite sur la maquette)
    var basePrice: Double {
        if repository.order.selectedBaseId == 2 { // Churros
            switch repository.order.churrosCount {
            case 5: return 3.00
            case 10: return 5.50
            case 15: return 7.50
            default: return 3.00
            }
        } else if let base = repository.getBases().first(where: { $0.id == repository.order.selectedBaseId }) {
            let extra = (repository.order.selectedBaseId == 0 && repository.order.isKingSize) ? 1.00 : 0.00
            return base.price + extra
        }
        return 0.0
    }
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 18) {
                
                // --- SECTION 1 : Your sweet ---
                HStack {
                    Text("Your sweet")
                        .font(.title3)
                    Spacer()
                    Text(String(format: "€ %.2f", basePrice))
                        .font(.title3)
                }
                
                VStack(spacing: 12) {
                    ForEach(repository.getBases()) { sweet in
                        SweetRowView(sweet: sweet, order: $repository.order)
                    }
                }
                
                Divider()
                
                // --- SECTION 2 : Topping ---
                Text("Topping")
                    .font(.title3)
                
                VStack(spacing: 12) {
                    ForEach(repository.getToppings()) { topping in
                        ToppingRowView(topping: topping, order: $repository.order)
                    }
                }
                
                Divider()
                
                // --- SECTION 3 : Extras ---
                Text("Extras")
                    .font(.title3)
                    .foregroundColor(repository.order.selectedBaseId == 2 ? .gray.opacity(0.5) : .primary)
                
                VStack(spacing: 12) {
                    ForEach(repository.getSupplements()) { extra in
                        ExtraRowView(extra: extra, order: $repository.order)
                    }
                }
                
                Spacer()
                
                // --- SECTION 4 : Prix total & Bouton Order ---
                HStack {
                    Text("Price")
                        .font(.title2)
                    Spacer()
                    Text(String(format: "€ %.2f", repository.getTotalPrice()))
                        .font(.title2.bold())
                }
                
                Button(action: {
                    navigateToSummary = true
                }) {
                    Text("Order")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.purple)
                        .cornerRadius(25)
                }
            }
            .padding()
            .navigationTitle("Sweet Treats")
            .navigationDestination(isPresented: $navigateToSummary) {
                // Placeholder vers le 2ème écran
                Text("Écran 2 : Your order")
            }
        }
    }
}

#Preview {
    OrderView()
}
