import SwiftUI
import Combine

class ProductDetailViewModel: ObservableObject {

    let product: Product
    
    @Published var size: ProductSize = .small

    init(product: Product) {
        self.product = product
    }

    var totalPrice: Int {
        priceForSize()
    }

    var imageSize: CGFloat {
        switch size {
        case .small: return 180
        case .medium: return 220
        case .large: return 250
        }
    }

    private func priceForSize() -> Int {
        switch size {
        case .small: return product.price
        case .medium: return product.price + 80
        case .large: return product.price + 120
        }
    }
}



struct ProductDetailView: View {

    @EnvironmentObject var cart: CartManager
    
    @State private var options = ProductOptions()
    @State private var cartMessage = ""
    @State private var showCartMessage = false
    @State private var lastAddedItem: CartItem?
    @State private var hideTask: DispatchWorkItem?
    
    @StateObject var vm: ProductDetailViewModel

    init(product: Product) {
        _vm = StateObject(wrappedValue: ProductDetailViewModel(product: product))
    }
    
    func hideCartMessage() {
        
        hideTask?.cancel()
        
        let task = DispatchWorkItem {
            withAnimation {
                showCartMessage = false
            }
        }
        
        hideTask = task
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2, execute: task)
    }

    var body: some View {

        ZStack {
            Color(hex: "161616")
                .ignoresSafeArea()
            .ignoresSafeArea()

            VStack (spacing: 20) {
                
                VStack {
                Image(vm.product.image)
                    .resizable()
                    .scaledToFit()
                    .frame(height: vm.imageSize)
                    .frame(maxWidth: .infinity)
                    .animation(.spring(), value: vm.size)
            }
            .frame(height: 250)
                
                VStack (spacing: 10) {
                    Text(vm.product.name)
                        .font(.largeTitle.bold())
                        .foregroundStyle(.white)
                        .multilineTextAlignment(.center)
                    
                    Text(vm.product.description)
                        .foregroundStyle(.white.opacity(0.8))
                        .multilineTextAlignment(.center)
                    
                }
                
                .frame(maxWidth: .infinity)
                Spacer()
            }
            .padding()

            .safeAreaInset(edge: .bottom) {

                VStack(spacing: 20) {
                    
                    switch vm.product.type {
                    case .cookie:
                        CookieOptions(size: $vm.size, options: $options)

                    case .croissant:
                        CroissantOptions(size: $vm.size, options: $options)

                    case .coffee:
                        CoffeeOptions(size: $vm.size, options: $options)

                    case .iceLatte:
                        IceLatteOptions(size: $vm.size, options: $options)
                    }
                    Spacer()
                
                    
                    Text("Итого: \(vm.totalPrice) ₽")
                        .font(.title2.bold())
                        .foregroundStyle(.white)

                    if showCartMessage {
                        VStack(spacing: 12) {
                            
                            Text(cartMessage)
                                .font(.headline)
                                .padding()
                                .background(Color.gray.opacity(0.1))
                                .foregroundStyle(.white)
                                .clipShape(Capsule())
                                .transition(.move(edge: .top).combined(with: .opacity))
                            
                            Button("Отменить") {
                                
                                if let item = lastAddedItem {
                                    
                                    cart.decrease(item)
                                    
                                    cartMessage = "Удалено из корзины!"
                                    
                                    withAnimation { showCartMessage = true
                                    }
                                    
                                    hideCartMessage()
                                }
                            }
                                .font(.headline)
                                .padding()
                                .background(Color.gray.opacity(0.7))
                                .foregroundStyle(.white)
                                .clipShape(Capsule())
                                .transition(.move(edge: .top).combined(with: .opacity))
                        }
                    }
                    
                    Button("Добавить в заказ") {
                        
                        cart.add(product: vm.product, size: vm.size, options: options)
                        
                        lastAddedItem = cart.findItem(
                            product: vm.product,
                            size: vm.size,
                            options: options
                        )
                        
                        cartMessage = "Добавлено в корзину!"
                        
                        withAnimation {

                            showCartMessage = true

                        }
                        
                        hideCartMessage()
                    }
                    .font(.headline)
                    .frame(maxWidth: .infinity, minHeight: 60)
                    .foregroundStyle(.white)
                    .background(.ultraThinMaterial)
                    .clipShape(Capsule())
                }
                .padding()
            }
        }
    }
}


#Preview {
    MenuView()
        .environmentObject(CartManager())
}
