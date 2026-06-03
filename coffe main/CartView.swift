import SwiftUI

struct EmptyCartView: View {
    
    @EnvironmentObject var cart: CartManager
    
    var body: some View {
            VStack(spacing: 20) {
                Image(systemName: "cart")
                
                    .font(.system(size: 70))
                
                    .foregroundStyle(.white.opacity(0.7))
                
                Text("Корзина пуста")
                
                    .font(.largeTitle.bold())
                
                    .foregroundStyle(.white)
                
                Text("Добавьте что-нибудь вкусное ☕️")
                
                    .foregroundStyle(.gray)
                
            }
            .frame(maxHeight: .infinity)
            .transition(.opacity.combined(with: .scale))
            .animation(.spring(), value: cart.items.isEmpty)
        }
    }

struct CartContentView: View {

    @EnvironmentObject var cart: CartManager

    var body: some View {

        VStack(spacing: 0) {

            ScrollView(showsIndicators: false) {

                LazyVStack(spacing: 18) {

                    ForEach(cart.items) { item in
                        CartCardsView(item: item)
                    }

                }
                .padding(.horizontal)
                .padding(.top, 12)
                .padding(.bottom, 120)
            }

        }
        .safeAreaInset(edge: .bottom) {

            VStack(spacing: 16) {

                HStack {

                    VStack(alignment: .leading, spacing: 4) {

                        Text("Итого")
                            .font(.headline)
                            .foregroundStyle(.gray)

                        Text("\(cart.totalPrice) ₽")
                            .font(.system(size: 34, weight: .bold))
                            .foregroundStyle(.white)
                    }

                    Spacer()

                    NavigationLink {
                        CheckoutView()
                    } label: {
                        HStack(spacing: 10) {

                            Text("Оформить")

                            Image(systemName: "arrow.right")
                        }
                        .font(.headline)
                        .foregroundStyle(.black)
                        .frame(height: 58)
                        .padding(.horizontal, 24)
                        .background(.white)
                        .clipShape(Capsule())
                    }
                }
            }
            .padding()
            .background(
                Color.white.opacity(0.06)
                    .background(.ultraThinMaterial)
            )
        }
    }
}

struct CartView: View {
    
    @EnvironmentObject var cart: CartManager
    
    var body: some View {
        
        ZStack {
            Color(hex: "161616")
                .ignoresSafeArea()
            
                if !cart.items.isEmpty {
                    CartContentView()
                } else {
                    EmptyCartView()
                }
        }
    }
}



struct CartCardsView: View {
    
    let item: CartItem
    
    @EnvironmentObject var cart: CartManager
    
    var body: some View {

            HStack(spacing: 4)
            {

                Image(item.product.image)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 120)
                    .frame(maxWidth: .infinity)
                
                VStack(alignment: .leading, spacing: 6) {
                    
                    Text(item.product.name)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .font(.system(size: 32, weight: .semibold))
                    
                    Text("\(cart.price(for: item)) ₽")
                        .font(.title3.bold())
                    
                    if item.options.sugar {
                        Text("С сахаром")
                            .font(.caption)
                            .foregroundStyle(.gray)
                    }
                    
                    if item.options.baked {

                        Text("Подогрето")
                            .font(.caption)
                            .foregroundStyle(.gray)
                    }
                    
                    HStack(spacing: 16) {

                        Button {
                            cart.decrease(item)
                            
                        } label: {

                            Image(systemName: "minus.circle.fill")
                                .foregroundStyle(.black)
                                .font(.system(size: 32))
                                .frame(width: 44, height: 44)
                        }

                        Text("\(item.quantity)")
                            .font(.system(size: 32, weight: .semibold))
                            .contentTransition(.numericText())
                            .animation(.spring(), value: item.quantity)
                        
                        Button {
                            cart.increase(item)
                        } label: {

                            Image(systemName: "plus.circle.fill")
                                .foregroundStyle(.black)
                                .font(.system(size: 32))
                                .frame(width: 44, height: 44)

                        }

                    }
                }
            }
            .padding()
            .background(.white)
            .cornerRadius(20)
            .shadow(color: .black.opacity(0.1), radius: 10, y: 5)
            .transition(.move(edge: .leading).combined(with: .opacity))
        }
    }

#Preview {
    WelcomeView()
        .environmentObject(CartManager())
}
