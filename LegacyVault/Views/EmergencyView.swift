import SwiftUI

struct EmergencyView: View {
    @EnvironmentObject private var vaultViewModel: VaultViewModel
    @State private var showPackManager = false

    private var emergencyEntries: [VaultEntry] {
        vaultViewModel.nonSensitiveEntries
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                LegacySectionHeader("Mode urgence")

                LegacyCard {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(alignment: .top) {
                            Image(systemName: "exclamationmark.triangle.fill")
                                .foregroundStyle(.orange)
                                .font(.title2)
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Acces prioritaire en lecture seule")
                                    .font(.headline)
                                Text("Cette zone affiche uniquement les elements non sensibles et reste volontairement simple.")
                                    .font(.footnote)
                                    .foregroundStyle(.secondary)
                            }
                        }

                        Button {
                            showPackManager = true
                        } label: {
                            Text("Ouvrir le pack d'urgence")
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.indigo)
                    }
                }

                LegacySectionHeader("Contacts cles")

                if emergencyEntries.isEmpty {
                    EmptyStateView(
                        systemImage: "person.crop.circle.badge.exclamationmark",
                        title: "Aucune information partageable",
                        message: "Ajoutez des donnees non sensibles pour rendre ce mode utile."
                    )
                } else {
                    VStack(spacing: 12) {
                        ForEach(emergencyEntries) { entry in
                            LegacyCard {
                                VaultEntryRow(entry: entry)
                            }
                        }
                    }
                }

                SecurityNoticeView(
                    title: "Lecture seule",
                    message: "Le mode urgence ne doit jamais exposer de donnees sensibles ni modifier le coffre principal."
                )
            }
            .padding(24)
        }
        .background(LegacyBackgroundView())
        .navigationTitle("Urgence")
        .sheet(isPresented: $showPackManager) {
            NavigationStack {
                EmergencyPackView(showsDismissButton: true)
            }
        }
    }
}
