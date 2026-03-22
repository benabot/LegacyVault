import SwiftUI
import UIKit

struct LegacyBackgroundView: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(.systemGroupedBackground),
                    Color(.secondarySystemGroupedBackground)
                ],
                startPoint: .top,
                endPoint: .bottom
            )

            Circle()
                .fill(Color.indigo.opacity(0.10))
                .frame(width: 220, height: 220)
                .blur(radius: 10)
                .offset(x: 120, y: -280)

            Circle()
                .fill(Color.blue.opacity(0.08))
                .frame(width: 180, height: 180)
                .blur(radius: 16)
                .offset(x: -140, y: 260)
        }
        .ignoresSafeArea()
    }
}

struct LegacyLogoView: View {
    var size: CGFloat = 112
    var showsWordmark: Bool = false

    private var cornerRadius: CGFloat {
        size * 0.28
    }

    var body: some View {
        VStack(spacing: showsWordmark ? 14 : 0) {
            ZStack {
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(.white)
                    .shadow(color: .black.opacity(0.08), radius: 18, x: 0, y: 10)

                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.indigo.opacity(0.18),
                                Color.blue.opacity(0.12)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )

                Circle()
                    .strokeBorder(Color.indigo.opacity(0.16), lineWidth: max(size * 0.06, 4))
                    .frame(width: size * 0.58, height: size * 0.58)

                Image(systemName: "shield.fill")
                    .font(.system(size: size * 0.36, weight: .bold))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.indigo, .blue],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )

                Circle()
                    .fill(.white)
                    .frame(width: size * 0.11, height: size * 0.11)
                    .offset(y: size * 0.13)
            }
            .frame(width: size, height: size)

            if showsWordmark {
                VStack(spacing: 4) {
                    Text("Legacy Vault")
                        .font(.title2.weight(.bold))
                    Text("Coffre local chiffre")
                        .font(.footnote.weight(.semibold))
                        .foregroundStyle(.secondary)
                        .tracking(0.8)
                }
                .multilineTextAlignment(.center)
            }
        }
    }
}

struct LegacyCard<Content: View>: View {
    let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        content
            .padding(20)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .fill(Color(.secondarySystemGroupedBackground))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .strokeBorder(Color.primary.opacity(0.05), lineWidth: 1)
            )
            .shadow(color: Color.black.opacity(0.06), radius: 18, x: 0, y: 8)
    }
}

struct LegacySectionHeader: View {
    let title: String
    var actionTitle: String?
    var action: (() -> Void)?

    init(_ title: String, actionTitle: String? = nil, action: (() -> Void)? = nil) {
        self.title = title
        self.actionTitle = actionTitle
        self.action = action
    }

    var body: some View {
        HStack {
            Text(title.uppercased())
                .font(.caption.weight(.semibold))
                .tracking(1.2)
                .foregroundStyle(.secondary)

            Spacer()

            if let actionTitle, let action {
                Button(actionTitle, action: action)
                    .font(.footnote.weight(.semibold))
                    .tint(.indigo)
            }
        }
    }
}

struct LegacyDismissButton: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        Button {
            dismiss()
        } label: {
            Label("Fermer", systemImage: "xmark")
        }
        .font(.subheadline.weight(.semibold))
    }
}

struct CategoryChip: View {
    let title: String
    var selected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline.weight(.semibold))
                .padding(.horizontal, 14)
                .padding(.vertical, 9)
                .foregroundStyle(selected ? .indigo : .secondary)
                .background(
                    Capsule(style: .continuous)
                        .fill(selected ? Color.indigo.opacity(0.16) : Color(.tertiarySystemGroupedBackground))
                )
        }
        .buttonStyle(.plain)
    }
}

struct VaultCardView: View {
    let vaultName: String
    let totalEntriesCount: Int
    let shareableEntriesCount: Int
    let includesSensitiveEntries: Bool
    let updatedAt: Date

    private var ratio: Double {
        guard totalEntriesCount > 0 else { return 0 }
        return Double(shareableEntriesCount) / Double(totalEntriesCount)
    }

    var body: some View {
        LegacyCard {
            VStack(alignment: .leading, spacing: 16) {
                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Progression du coffre")
                            .font(.headline)
                        Text(vaultName)
                            .font(.title3.weight(.semibold))
                        Text("Mise a jour \(updatedAt.formatted(date: .abbreviated, time: .shortened))")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }

                    Spacer()

                    Image(systemName: "shield.fill")
                        .font(.title2.weight(.bold))
                        .foregroundStyle(.indigo)
                        .padding(12)
                        .background(Color.indigo.opacity(0.12), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
                }

                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        Text("\(shareableEntriesCount)/\(totalEntriesCount)")
                            .font(.title.weight(.bold))
                            .foregroundStyle(.primary)
                        Spacer()
                        Text("Elements partageables")
                            .font(.footnote.weight(.semibold))
                            .foregroundStyle(.secondary)
                    }

                    ProgressView(value: ratio)
                        .tint(.indigo)

                    Text(includesSensitiveEntries ? "Le partage peut inclure les donnees sensibles." : "Le partage exclut les donnees sensibles.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
        }
    }
}

struct VaultEntryRow: View {
    let entry: VaultEntry

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: entry.category.symbolName)
                .font(.headline)
                .foregroundStyle(.indigo)
                .frame(width: 42, height: 42)
                .background(Color.indigo.opacity(0.12), in: RoundedRectangle(cornerRadius: 14, style: .continuous))

            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(entry.displayTitle)
                        .font(.headline)
                        .foregroundStyle(.primary)
                    Spacer(minLength: 8)
                    if entry.isSensitive {
                        Text("Masque")
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(.orange)
                    }
                }

                Text(entry.category.rawValue)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Text(entry.previewText)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
            }
        }
        .padding(.vertical, 2)
    }
}

struct EmptyStateView: View {
    let systemImage: String
    let title: String
    let message: String
    var actionTitle: String?
    var action: (() -> Void)?

    var body: some View {
        LegacyCard {
            VStack(spacing: 14) {
                Image(systemName: systemImage)
                    .font(.system(size: 28, weight: .semibold))
                    .foregroundStyle(.indigo)
                    .padding(14)
                    .background(Color.indigo.opacity(0.10), in: Circle())

                Text(title)
                    .font(.headline)

                Text(message)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)

                if let actionTitle, let action {
                    Button(actionTitle, action: action)
                        .buttonStyle(.borderedProminent)
                        .tint(.indigo)
                }
            }
            .frame(maxWidth: .infinity)
        }
    }
}

struct SecurityNoticeView: View {
    let title: String
    let message: String
    var systemImage: String = "lock.shield"

    var body: some View {
        LegacyCard {
            HStack(alignment: .top, spacing: 14) {
                Image(systemName: systemImage)
                    .foregroundStyle(.indigo)
                    .font(.headline)
                    .padding(10)
                    .background(Color.indigo.opacity(0.12), in: RoundedRectangle(cornerRadius: 12, style: .continuous))

                VStack(alignment: .leading, spacing: 6) {
                    Text(title)
                        .font(.headline)
                    Text(message)
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
        }
    }
}

struct SecureRevealView: View {
    let title: String
    let message: String
    let actionTitle: String
    let onReveal: () -> Void

    var body: some View {
        LegacyCard {
            VStack(spacing: 14) {
                Image(systemName: "eye.slash")
                    .font(.title2.weight(.semibold))
                    .foregroundStyle(.indigo)
                    .padding(14)
                    .background(Color.indigo.opacity(0.12), in: Circle())

                Text(title)
                    .font(.headline)

                Text(message)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)

                Button(actionTitle, action: onReveal)
                    .buttonStyle(.borderedProminent)
                    .tint(.indigo)
            }
            .frame(maxWidth: .infinity)
        }
    }
}

struct ShareableFile: Identifiable {
    let id = UUID()
    let url: URL
}

struct ShareSheet: UIViewControllerRepresentable {
    let items: [Any]

    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: items, applicationActivities: nil)
    }

    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}
