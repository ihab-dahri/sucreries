import SwiftUI

struct SummaryView: View {
    @ObservedObject var repository: SweetsRepoDummyImpl
    @Environment(\.openURL) private var openURL
    @State private var showSimulatorAlert = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            
            
            HStack(alignment: .top, spacing: 16) {
                if let base = repository.getSelectedBase() {
                    Image(base.name.lowercased())
                        .resizable()
                        .scaledToFit()
                        .frame(width: 110, height: 110)
                }
                
                VStack(alignment: .leading, spacing: 8) {
                    Text(repository.getSummaryDescription())
                        .font(.title3)
                        .fixedSize(horizontal: false, vertical: true)
                    
                    Text(String(format: "€ %.2f", repository.getTotalPrice()))
                        .font(.title3.bold())
                }
                
                Spacer()
            }
            .padding(.top, 8)
            
           
            HStack(alignment: .center, spacing: 12) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Your comment")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    TextField("Write your comment...", text: $repository.order.comment)
                        .textFieldStyle(.plain)
                }
                .padding(10)
                .background(Color(.systemGray6))
                .cornerRadius(8)
                .overlay(
                    Rectangle()
                        .frame(height: 1)
                        .foregroundColor(.gray),
                    alignment: .bottom
                )
                
                Button(action: sendEmail) {
                    Text("Send")
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 12)
                        .background(Color.purple)
                        .cornerRadius(25)
                }
            }
            
            Spacer()
        }
        .padding()
        .navigationTitle("Your order")
        .alert("Simulation d'envoi de mail", isPresented: $showSimulatorAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("Destinataire : comment@sweet-treats.com\nSujet : Comment\n\n\(repository.getEmailBody())")
        }
    }
    
    private func sendEmail() {
        let recipient = "comment@sweet-treats.com"
        let subject = "Comment"
        let body = repository.getEmailBody()
        
        var components = URLComponents()
        components.scheme = "mailto"
        components.path = recipient
        components.queryItems = [
            URLQueryItem(name: "subject", value: subject),
            URLQueryItem(name: "body", value: body)
        ]
        
        if let url = components.url {
            openURL(url) { accepted in
               
                if !accepted {
                    showSimulatorAlert = true
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        SummaryView(repository: Injector.sweetsRepository)
    }
}
