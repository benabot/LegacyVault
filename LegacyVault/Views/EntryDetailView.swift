import SwiftUI

struct EntryDetailView: View {
    @EnvironmentObject private var vaultViewModel: VaultViewModel
    @Environment(\.dismiss) private var dismiss

    private let originalEntry: VaultEntry?
    private let showsDismissButton: Bool
    @State private var draft: VaultEntry
    @State private var isContentRevealed = false
    @State private var showDeleteConfirmation = false

    init(entry: VaultEntry?, showsDismissButton: Bool = false) {
        self.originalEntry = entry
        self.showsDismissButton = showsDismissButton
        _draft = State(initialValue: entry ?? VaultEntry(category: .identity, title: "", content: "", isSensitive: true))
    }

    private var isNewEntry: Bool {
        originalEntry == nil
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                LegacySectionHeader(isNewEntry ? "Nouvelle entree" : "Details de l'entree")

                LegacyCard {
                    VStack(alignment: .leading, spacing: 16) {
                        TextField("Titre", text: $draft.title)
                            .font(.title3.weight(.semibold))

                        Picker("Categorie", selection: $draft.category) {
                            ForEach(EntryCategory.allCases) { category in
                                Text(category.rawValue).tag(category)
                            }
                        }
                        .pickerStyle(.menu)

                        Toggle("Entree sensible", isOn: $draft.isSensitive)
                    }
                }

                LegacyCard {
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Contenu")
                            .font(.headline)

                        if draft.isSensitive && !isContentRevealed {
                            SecureRevealView(
                                title: "Donnees masquees",
                                message: "Authentifiez-vous pour acceder a ces informations.",
                                actionTitle: "Reveler le contenu"
                            ) {
                                isContentRevealed = true
                            }
                        } else {
                            TextEditor(text: $draft.content)
                                .frame(minHeight: 180)
                                .scrollContentBackground(.hidden)
                                .padding(12)
                                .background(Color(.systemBackground), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
                        }
                    }
                }

                LegacyCard {
                    VStack(alignment: .leading, spacing: 12) {
                        Button {
                            saveEntry()
                        } label: {
                            Text("Enregistrer")
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.indigo)

                        if !isNewEntry {
                            Button(role: .destructive) {
                                showDeleteConfirmation = true
                            } label: {
                                Text("Supprimer l'entree")
                                    .frame(maxWidth: .infinity)
                            }
                            .buttonStyle(.bordered)
                        }
                    }
                }

                if let updatedAt = originalEntry?.updatedAt {
                    Text("Derniere mise a jour le \(updatedAt.formatted(date: .abbreviated, time: .shortened))")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .padding(.horizontal, 4)
                }
            }
            .padding(24)
        }
        .background(LegacyBackgroundView())
        .navigationTitle(draft.displayTitle)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            if showsDismissButton {
                ToolbarItem(placement: .topBarLeading) {
                    LegacyDismissButton()
                }
            }
        }
        .confirmationDialog(
            "Supprimer cette entree ?",
            isPresented: $showDeleteConfirmation,
            titleVisibility: .visible
        ) {
            Button("Supprimer", role: .destructive) {
                if let originalEntry {
                    vaultViewModel.deleteEntry(originalEntry)
                    dismiss()
                }
            }
        }
    }

    private func saveEntry() {
        var entry = draft
        let now = Date()
        if isNewEntry {
            entry.createdAt = now
        }
        entry.updatedAt = now
        vaultViewModel.saveEntry(entry)
        dismiss()
    }
}
