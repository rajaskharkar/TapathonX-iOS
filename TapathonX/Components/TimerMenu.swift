import SwiftUI

struct TimerMenu: View {
    let selectedSeconds: Int
    let enabled: Bool
    let onSecondsSelected: (Int) -> Void

    var body: some View {
        Menu {
            ForEach(TimerOptions.values, id: \.self) { seconds in
                Button("\(seconds)") {
                    onSecondsSelected(seconds)
                }
            }
        } label: {
            HStack(spacing: 4) {
                Text("\(selectedSeconds)s")
                    .font(.subheadline)
                    .fontWeight(.semibold)

                Image(systemName: "chevron.down")
                    .font(.caption)
            }
            .foregroundStyle(Color.tapathonRed)
            .frame(maxWidth: .infinity)
            .frame(height: 44)
            .background(Color.white)
            .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
        }
        .disabled(!enabled)
        .opacity(enabled ? 1.0 : 0.72)
        .accessibilityLabel("Timer")
        .accessibilityValue("\(selectedSeconds) seconds")
    }
}
