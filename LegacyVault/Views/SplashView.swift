import SwiftUI

struct SplashView: View {
    var body: some View {
        ZStack {
            LegacyBackgroundView()

            VStack(spacing: 18) {
                Spacer()

                Image(systemName: "shield.fill")
                    .font(.system(size: 34, weight: .bold))
                    .foregroundStyle(.indigo)
                    .padding(22)
                    .background(.white, in: RoundedRectangle(cornerRadius: 22, style: .continuous))
                    .shadow(color: .black.opacity(0.08), radius: 16, x: 0, y: 8)

                VStack(spacing: 8) {
                    Text("Legacy Vault")
                        .font(.largeTitle.bold())
                        .multilineTextAlignment(.center)

                    Text("Coffre local chiffre pour vos consignes essentielles")
                        .font(.body)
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
