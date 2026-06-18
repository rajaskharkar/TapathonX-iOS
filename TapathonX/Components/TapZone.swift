import SwiftUI

struct TapZone: View {
    let text: String
    let onTap: () -> Void

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .fill(Color.white)
                .shadow(color: .black.opacity(0.08), radius: 2, x: 0, y: 1)

            Text(text)
                .foregroundStyle(.black)
                .multilineTextAlignment(.center)
                .font(.title3)
                .fontWeight(.regular)
                .lineSpacing(4)
                .padding(20)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .contentShape(Rectangle())
        .onTapGesture {
            onTap()
        }
        .accessibilityLabel(text.replacingOccurrences(of: "\n", with: ", "))
    }
}
