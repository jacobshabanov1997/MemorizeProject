//
//  ThemeEditor.swift
//  Memorize
//
//  Created by Jacob  on 26.02.2026.
//

import SwiftUI

struct ThemeEditor: View {
    @Binding var theme: Theme
    
    @State private var emojisToAdd = ""
    
    private let emojiFont = Font.system(size: 40)
    
    var body: some View {
        Form {
            nameSection
            emojisSection
            cardCountSection
            colorSection
        }
        .frame(minWidth: 300, minHeight: 350)
        .navigationTitle("Edit \(theme.name)")
    }
    
    // MARK: - Sections
    
    // Название темы
    private var nameSection: some View {
        Section("Name") {
            TextField("Name", text: $theme.name)
        }
    }
    
    // Добавление и удаление эмодзи
    private var emojisSection: some View {
        Section("Emojis") {
            // поле для добавления новых эмодзи
            TextField("Add emojis here", text: $emojisToAdd)
                .font(emojiFont)
                .onChange(of: emojisToAdd) {
                    let newEmojis = emojisToAdd.uniqued.map(String.init)
                    let combined = newEmojis + theme.emojis
                    theme.emojis = combined.uniqued()
                }
            // сетка существующих эмодзи — тап удаляет
            removeEmojisView
        }
    }
    
    // Сетка эмодзи для удаления
    private var removeEmojisView: some View {
        VStack(alignment: .trailing) {
            Text("Tap to remove")
                .font(.caption)
                .foregroundStyle(.gray)
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 40))]) {
                ForEach(theme.emojis, id: \.self) { emoji in
                    Text(emoji)
                        .onTapGesture {
                            // не даём удалить если останется меньше 2 эмодзи
                            if theme.emojis.count > 2 {
                                theme.emojis.removeAll { $0 == emoji }
                                // корректируем количество пар если стало больше чем эмодзи
                                theme.numberOfPairsOfCards = min(theme.numberOfPairsOfCards, theme.emojis.count)
                            }
                        }
                }
            }
        }
        .font(emojiFont)
    }
    
    // Количество пар карточек
    private var cardCountSection: some View {
        Section("Number of pairs") {
            Stepper("\(theme.numberOfPairsOfCards) pairs", value: $theme.numberOfPairsOfCards,
                    in: 2...max(2, theme.emojis.count))
        }
    }
    
    // Цвет темы
    private var colorSection: some View {
        Section("Color") {
            ColorPicker("Theme color", selection: Binding(
                get: { Color(rgba: theme.rgba) },
                set: { theme.rgba = RGBA(color: $0) }
            ))
        }
    }
}
