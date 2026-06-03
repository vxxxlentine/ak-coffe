import SwiftUI
import Combine

struct CartItem: Identifiable, Codable {
    let id: UUID = UUID()
    let product: Product
    let size: ProductSize
    var options: ProductOptions
    var quantity: Int
}

final class CartManager: ObservableObject {
    
    @Published var items: [CartItem] = []
    
    private let cartKey = "saved_cart"
    
    var totalQuantity: Int {
        items.reduce(0) { $0 + $1.quantity }
    }
    
    var totalPrice: Int {
        items.reduce(0) { result, item in result + price(for: item) * item.quantity}
    }
    
    func saveCart() {

        do {

            let data = try JSONEncoder().encode(items)

            UserDefaults.standard.set(data, forKey: cartKey)

        } catch {
            
            print("Ошибка сохранения корзины:", error)
        }
    }
    
    func loadCart() {

        guard let data = UserDefaults.standard.data(forKey: cartKey)
        else { return }

        do {

            items = try JSONDecoder().decode(
                [CartItem].self,
                from: data
            )

        } catch {

            print("Ошибка загрузки корзины:", error)
        }
    }
    
    init() {
        loadCart()
    }
    
    
    
    func add(product: Product, size: ProductSize, options: ProductOptions) {

          if let index = items.firstIndex(where: {

              $0.product.name == product.name && $0.size == size && $0.options == options

          }) {

              items[index].quantity += 1
               
          } else {

              items.append(

                  CartItem(product: product, size: size, options: options, quantity: 1)

              )

          }
        
        saveCart()

      }

      func remove(_ item: CartItem) {

          items.removeAll { $0.id == item.id }

      }

      func increase(_ item: CartItem) {

          guard let index = items.firstIndex(where: { $0.id == item.id }) else { return }

          items[index].quantity += 1

          saveCart()
      }

      func decrease(_ item: CartItem) {

          guard let index = items.firstIndex(where: { $0.id == item.id }) else { return }

          items[index].quantity -= 1

          if items[index].quantity <= 0 {

              withAnimation(.spring()) {

                  items.remove(at: index)

              }
              
          }

          saveCart()
      }
    
    //MARK: удалить если не работает
    func findItem(product: Product, size: ProductSize,  options: ProductOptions) -> CartItem? {
        items.first {
            $0.product.name == product.name &&
            $0.size == size && $0.options == options
        }
    }

      func price(for item: CartItem) -> Int {

          switch item.size {

          case .small: return item.product.price

          case .medium: return item.product.price + 80

          case .large: return item.product.price + 120

          }

      }
}

struct MiniCartView: View {
    @EnvironmentObject var cart: CartManager
    var body: some View {

        NavigationLink {
            CartView()
        } label: {
            
            HStack {

                HStack(spacing: 8) {

                    Image(systemName: "cart.fill")

                    Text("\(cart.totalQuantity) товаров")
                        .fontWeight(.semibold)
                }

                Spacer()

                Text("\(cart.totalPrice) ₽")
                    .fontWeight(.bold)
            }
            .padding()
            .foregroundStyle(.white)
            .frame(height: 65)
            .frame(maxWidth: .infinity)
            .background(Color.gray.opacity(0.85))
            .clipShape(Capsule())
            .padding(.horizontal)
        }
    }
}


#Preview {
    MenuView()
            .environmentObject(CartManager())
}
