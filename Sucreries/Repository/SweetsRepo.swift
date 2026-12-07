import Foundation
import Combine

protocol SweetsRepository: ObservableObject {
    var sweets: [Sweet] { get }
    var order: Order { get set }
    
    func getBases() -> [Sweet]
    func getToppings() -> [Sweet]
    func getSupplements() -> [Sweet]
    func getTotalPrice() -> Double
    func getSelectedBase() -> Sweet?
    func getSummaryDescription() -> String
    func getEmailBody() -> String
}
