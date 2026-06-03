import SwiftUI

    struct MenuView: View {
        
        var body: some View {
            
            NavigationStack {
                ZStack {
                    Color(hex: "161616")
                        .ignoresSafeArea()
                    
                    ScrollView {
                        VStack (alignment: .leading, spacing: 20) {
                            
                            Text("Меню")
                                .font(.largeTitle.bold())
                                .foregroundStyle(.white)
                            
                            ForEach(products, id: \.name) { product in
                                
                                NavigationLink {
                                    ProductDetailView(product: product)
                                } label: {
                                    
                                    ProductCard(product: product)
                                    
                                }
                                .buttonStyle(.plain)
                            }
                            
                            VStack(alignment: .leading, spacing: 6) {
                                
                                Text("Есть идеи?")
                                    .font(.system(size: 32, weight: .bold))
                                    .foregroundStyle(.white)

                                Text("Мы всегда открыты к улучшениям")
                                    .font(.system(size: 22, weight: .regular))
                                        .foregroundStyle(.white.opacity(0.7))
                            }
                            .padding(.top, 5)
                        }
                        
                        .padding()
                    }
                    .safeAreaInset(edge: .bottom) {

                        MiniCartView()
                    }
                }
            }
        }
    }

