//
//  ThemeChooser.swift
//  Memorize
//
//  Created by Jacob  on 26.02.2026.
//

import SwiftUI

struct ThemeChooser: View {
    @Environment(ThemeStore.self) var store
    
    @State private var showThemeEditor = false
    
    var body: some View {
        @Bindable var store = store
        NavigationStack {
            List {
                ForEach(store.themes) { theme in
                    NavigationLink(value: theme) {
                        ThemeRowView(theme: theme)
                    }
                    .swipeActions(edge: .leading) {
                        Button {
                            if let index = store.themes.firstIndex(where: { $0.id == theme.id }) {
                                store.cursorIndex = index  // ❌ было true, ✅ должен быть index
                                showThemeEditor = true
                            }
                        } label: {
                            Label("Edit", systemImage: "pencil")
                        }
                        .tint(.blue)
                    }
                }
                .onDelete { indexSet in
                    store.themes.remove(atOffsets: indexSet)
                }
            }
            .navigationTitle("Choose Theme")
            .navigationDestination(for: Theme.self) { theme in
                EmojiMemoryGameView(viewModel: EmojiMemoryGame(theme: theme))
            }
            .toolbar {
                Button {
                    store.themes.append(Theme(
                        name: "New",
                        emojis: ["😀"],
                        numberOfPairsOfCards: 1,
                        rgba: RGBA(color: .gray)
                    ))
                    store.cursorIndex = store.themes.count - 1
                    showThemeEditor = true
                } label: {
                    Image(systemName: "plus")
                }
            }
            .sheet(isPresented: $showThemeEditor) {
                ThemeEditor(theme: $store.themes[store.cursorIndex])
                    .font(nil)
            }
        }
    }
}

struct ThemeRowView: View {
    let theme: Theme
    
    var body: some View {
        HStack {
            RoundedRectangle(cornerRadius: 6)
                .fill(theme.color)
                .frame(width: 30, height: 30)
            VStack(alignment: .leading) {
                Text(theme.name)
                    .font(.headline)
                Text("\(theme.numberOfPairsOfCards) pairs")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            Text(theme.emojis.prefix(6).joined())
                .font(.caption)
        }
    }
}

#Preview {
    ThemeChooser()
}
