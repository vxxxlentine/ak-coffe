import SwiftUI

struct PrimaryButtonStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.title2.bold())
            .frame(width: 300, height: 90)
            .background(.white)
            .foregroundStyle(.black)
            .clipShape(Capsule())
    }
}
