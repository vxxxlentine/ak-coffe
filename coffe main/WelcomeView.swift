import SwiftUI

struct WelcomeView: View {
    @State private var isLoading = true
    
    var body: some View {
        Group {
            if isLoading {
                SplashView()
            } else {
                MenuView()
            }
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                isLoading = false
            }
        }
    }
}

struct SplashView: View {
    var body: some View {
        ZStack {
            
            Color(hex: "161616")
                .ignoresSafeArea()
            
            VStack (spacing: 30){
                Spacer()
                
                Text("AK Coffe")
                    .font(.system(size: 40, weight: .bold))
                    .foregroundColor(.white.opacity(0.70))
                
                Image("main")
                    .resizable()
                    .frame(width: 195, height: 275)
                
                Spacer()
            }
        }
    }
}

#Preview {
        WelcomeView()
}
