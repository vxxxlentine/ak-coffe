import SwiftUI

struct ToggleOptionButton: View {
    
    let title: String
    let systemImage: String
    let selectedColor: Color
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button {
            action()
        } label: {
            
            HStack(spacing: 10) {
                
                Image(systemName: isSelected ? "\(systemImage).fill" : systemImage)
                
                Text(title)
                    .fontWeight(.semibold)
            }
            .foregroundStyle(isSelected ? .black : .white)
            
            .padding(.horizontal, 20)
            
            .padding(.vertical, 14)
            
            .background(
                
                isSelected ? selectedColor : Color.white.opacity(0.15)
                
            )
            .clipShape(Capsule())
        }
        .animation(.spring(), value: isSelected)
    }
}

struct ModificationProductSizeButton: View {

    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {

        Button(title) {
            action()
        }
        .padding(10)
        .background(isSelected ? .white : .white.opacity(0.2))
        .foregroundStyle(isSelected ? .black : .white)
        .clipShape(Capsule())
    }
}

struct CookieOptions: View {
    
    @Binding var size: ProductSize
    @Binding var options: ProductOptions

    var body: some View {
        VStack(spacing: 20) {
            
            HStack(spacing: 12) {
                
                ModificationProductSizeButton(
                    title: "10 шт",
                    isSelected: size == .small
                ) {
                    size = .small
                }
                
                ModificationProductSizeButton(
                    title: "15 шт",
                    isSelected: size == .medium
                ) {
                    size = .medium
                }
                
                ModificationProductSizeButton(
                    title: "20 шт",
                    isSelected: size == .large
                ) {
                    size = .large
                }
            }
            
            ToggleOptionButton(
                title: "Подогреть",
                systemImage: "flame",
                selectedColor: .orange,
                isSelected: options.baked
            ) {
                options.baked.toggle()
            }
        }
    }
}

    
struct CroissantOptions: View {
    
    @Binding var size: ProductSize
    @Binding var options: ProductOptions
    
    var body: some View {
        
        VStack(spacing: 20) {
            
            HStack(spacing: 12) {
                
                ModificationProductSizeButton(
                    title: "3 шт",
                    isSelected: size == .small
                ) {
                    size = .small
                }
                
                ModificationProductSizeButton(
                    title: "6 шт",
                    isSelected: size == .medium
                ) {
                    size = .medium
                }
                
                ModificationProductSizeButton(
                    title: "9 шт",
                    isSelected: size == .large
                ) {
                    size = .large
                }
            }
            
            ToggleOptionButton(
                title: "Подогреть",
                systemImage: "flame",
                selectedColor: .orange,
                isSelected: options.baked
            ) {
                options.baked.toggle()
            }
            
        }
    }
}

struct CoffeeOptions: View{
            
            @Binding var size: ProductSize
            @Binding var options: ProductOptions
            
            var body: some View {
                
                VStack(spacing: 20) {
                    
                    HStack(spacing: 12) {
                        
                        ModificationProductSizeButton(
                            title: "0,2",
                            isSelected: size == .small
                        ) {
                            size = .small
                        }
                        
                        ModificationProductSizeButton(
                            title: "0,3",
                            isSelected: size == .medium
                        ) {
                            size = .medium
                        }
                        
                        ModificationProductSizeButton(
                            title: "0,5",
                            isSelected: size == .large
                        ) {
                            size = .large
                        }
                    }
                    
                    ToggleOptionButton(
                        title: "Сахар",
                        systemImage: "cube",
                        selectedColor: .white,
                        isSelected: options.sugar
                    ) {
                        options.sugar.toggle()
                    }
                }
            }
        }

struct IceLatteOptions: View {
    
    @Binding var size: ProductSize
    @Binding var options: ProductOptions
    
    var body: some View {
        
        VStack(spacing: 20) {
            
            HStack(spacing: 12) {
                
                ModificationProductSizeButton(
                    title: "0,2",
                    isSelected: size == .small
                ) {
                    size = .small
                }
                
                ModificationProductSizeButton(
                    title: "0,3",
                    isSelected: size == .medium
                ) {
                    size = .medium
                }
                
                ModificationProductSizeButton(
                    title: "0,5",
                    isSelected: size == .large
                ) {
                    size = .large
                }
            }
            
            ToggleOptionButton(
                title: "Сахар",
                systemImage: "cube",
                selectedColor: .white,
                isSelected: options.sugar
            ) {
                options.sugar.toggle()
            }
        }
    }
}

#Preview {
    MenuView()
            .environmentObject(CartManager())
}
