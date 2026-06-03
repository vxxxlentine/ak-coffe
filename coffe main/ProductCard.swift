import SwiftUI

  struct ProductCard: View {

        let product: Product

        var body: some View {

            VStack(alignment: .leading, spacing: 10) {

                Image(product.image)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 145)
                    .frame(maxWidth: .infinity)
                
                VStack(alignment: .leading, spacing: 6) {
                    
                    Text(product.name)
                        .font(.system(size: 32, weight: .semibold))
                    
                    Text(product.description)
                        .font(.system(size: 18, weight: .regular))
                        .foregroundStyle(.secondary)
                    
                    Text("от \(product.price) ₽")
                        .font(.title3.bold())
                }
            }
            .padding()
            .background(.white)
            .cornerRadius(20)
            .shadow(color: .black.opacity(0.1), radius: 10, y: 5)
        }
    }
