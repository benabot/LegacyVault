import SwiftUI

struct EntryListView: View {
    @EnvironmentObject private var vaultViewModel: VaultViewModel

    @State private var isPresentingNewEntry = false

    private var filteredEntries: [VaultEntry] {
        vaultViewModel.entries
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                LegacySectionHeader("Mes entrees")

                LegacyCard {
                    VStack(alignment: .leading, spacing: 14) {
                        TextField("Rechercher une entree...", text: $vaultViewModel.searchText)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled()
                            .padding(.vertical, 6)

                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 10) {
                                CategoryChip(title: "Tout", selected: vaultViewModel.selectedCategory == nil) {
                                    vaultViewModel.selectedCategory = nil
                                }

                                ForEach(EntryCategory.allCases) { category in
                                    CategoryChip(
                                        title: category.rawValue,
                                        selected: vaultViewModel.selectedCategory == category
                                    ) {
                                        vaultViewModel.selectedCategory = category
                                    }
                                }
                            }
                        }
                    }
                }

                if filteredEntries.isEmpty {
                    EmptyStateView(
                        systemImage: "tray",
                        title: "Aucune entree",
                        message: vaultViewModel.searchText.isEmpty
                            ? "Ajoutez votre premiere entree pour commencer."
                            : "Aucun resultat pour ce filtre."
                    ) {
                        isPresentingNewEntry = true
                    }
                } else {
                    VStack(spacing: 12) {
                        ForEach(filteredEntries) { entry in
                            NavigationLink {
                                EntryDetailView(entry: entry)
                            } label: {
                                LegacyCard {
                                    VaultEntryRow(entry: entry)
                                }
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
            }
            .padding(24)
        }
        .background(LegacyBackgroundView())
        .navigationTitle("Entrées")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    isPresentingNewEntry = true
                } label: {
                    Image(systemName: "plus")
                }
            }
        }
        .sheet(isPresented: $isPresentingNewEntry) {
            NavigationStack {
                EntryDetailView(entry: nil, showsDismissButton: true)
            }
        }
    }
}
