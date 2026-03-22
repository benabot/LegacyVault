import SwiftUI

struct SplashView: View {
    var body: some View {
        ZStack {
            LegacyBackgroundView()

            VStack(spacing: 18) {
                Spacer()

                LegacyLogoView(size: 148, showsWordmark: true)

                VStack(spacing: 8) {
                    Text("Un coffre local pour ce qui compte vraiment")
                        .font(.title3.weight(.semibold))
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                }

                Text("Aucun compte. Aucun cloud. Tout reste sur votre iPhone.")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .tracking(0.4)

                ProgressView()
                    .tint(.indigo)
                    .padding(.top, 6)

                Spacer()
            }
            .padding(24)
        }
    }
}
