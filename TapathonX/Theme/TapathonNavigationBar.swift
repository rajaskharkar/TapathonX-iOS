import SwiftUI

extension View {
    func tapathonNavigationBar() -> some View {
        self
            .toolbarBackground(Color.tapathonRed, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
    }
}
