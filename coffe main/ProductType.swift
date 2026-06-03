import SwiftUI

enum ProductType: String, Codable {
        case coffee
        case croissant
        case cookie
        case iceLatte
    }

    enum ProductSize: Codable {
        case small
        case medium
        case large
    }

    struct Product: Codable, Identifiable {
        let id = UUID()
        let name: String
        let description: String
        let price: Int
        let image: String
        let type: ProductType
    }

struct ProductOptions: Hashable, Codable {

    var sugar: Bool = false

    var baked: Bool = false

}

let products = loadProducts()
