import SwiftUI

struct CheckoutView: View {
    
    @EnvironmentObject var cart: CartManager
    @Environment(\.dismiss) var dismiss
    
    @State private var name = ""
    @State private var phone = ""
    @State private var comment = ""
    @State private var showSuccessAlert = false
    
    var isPhoneValid: Bool {
        let digits = phone.filter(\.isNumber)
        return digits.count >= 10
    }

    var isFormValid: Bool {
        !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        isPhoneValid
    }
    
    var body: some View {
        
        ZStack {
            
            Color(hex: "161616")
                .ignoresSafeArea()
            
            ScrollView(showsIndicators: false) {
                
                VStack(alignment: .leading, spacing: 28) {
                    
                    VStack(alignment: .leading, spacing: 8) {
                        
                        Text("Оформление заказа")
                            .font(.system(size: 38, weight: .bold))
                            .foregroundStyle(.white)
                        
                        Text("Заполните данные для заказа ☕️")
                            .foregroundStyle(.gray)
                    }
                    .padding(.top, 10)
                    
                    
                    VStack(spacing: 18) {
                        
                        VStack(alignment: .leading, spacing: 10) {
                            
                            Text("Имя")
                                .font(.headline)
                                .foregroundStyle(.white.opacity(0.8))
                            
                            TextField(
                                "",
                                text: $name,
                                prompt: Text("Ваше имя")
                                    .foregroundStyle(.white.opacity(0.4))
                            )
                            .padding()
                            .frame(height: 58)
                            .background(Color.white.opacity(0.08))
                            .foregroundColor(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 20))
                            
                            
                        }
                        
                        
                        VStack(alignment: .leading, spacing: 10) {
                            
                            Text("Телефон")
                                .font(.headline)
                                .foregroundStyle(.white.opacity(0.8))

                            TextField(
                                "",
                                text: $phone,
                                prompt: Text("Введите номер")
                                    .foregroundColor(.white.opacity(0.4))
                            )
                            .keyboardType(.phonePad)
                            .foregroundStyle(.white)
                            .padding()
                            .frame(height: 58)
                            .background(Color.white.opacity(0.08))
                            .clipShape(RoundedRectangle(cornerRadius: 20))
                        }
                            
                        
                        
                        VStack(alignment: .leading, spacing: 10) {
                            
                            Text("Комментарий")
                                .font(.headline)
                                .foregroundStyle(.white.opacity(0.8))
                            
                            TextEditor(text: $comment)
                                .scrollContentBackground(.hidden)
                                .frame(height: 140)
                                .padding(12)
                                .background(Color.white.opacity(0.08))
                                .foregroundColor(.white)
                                .clipShape(RoundedRectangle(cornerRadius: 20))
                        }
                    }
                    
                    
                    VStack(spacing: 16) {
                        
                        HStack {
                            
                            VStack(alignment: .leading, spacing: 4) {
                                
                                Text("Итого")
                                    .foregroundStyle(.gray)
                                
                                Text("\(cart.totalPrice) ₽")
                                    .font(.system(size: 34, weight: .bold))
                                    .foregroundStyle(.white)
                            }
                            
                            Spacer()
                        }
                        
                        
                        Button {
                            
                            cart.items.removeAll()
                            cart.saveCart()
                            
                            showSuccessAlert = true
                            
                        } label: {
                            
                            HStack(spacing: 12) {
                                
                                Text("Подтвердить заказ")
                                Image(systemName: "arrow.right")
                            }
                            .font(.headline)
                            .foregroundStyle(.black)
                            .frame(maxWidth: .infinity)
                            .frame(height: 62)
                            .background(isFormValid ? .white : .gray)
                            .clipShape(Capsule())
                        }
                        .disabled(!isFormValid)
                        .animation(.easeOut(duration: 0.2), value: isFormValid)
                        .alert("Заказ оформлен!", isPresented: $showSuccessAlert) {
                            
                            Button("OK") {
                                dismiss()
                            }
                            
                        } message: {
                            
                            Text("""
                            
                            Спасибо за заказ ☕️
                            
                            Мы скоро с Вами свяжемся!
                            
                            """)
                        }
                    }
                    .padding()
                    .background(Color.white.opacity(0.06))
                    .clipShape(RoundedRectangle(cornerRadius: 30))
                    
                }
                .padding()
            }
        }
    }
}
