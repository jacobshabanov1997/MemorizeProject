//
//  EmojiMemoryGame.swift
//  Memorize
//
//  Created by Jacob  on 19.11.2025.
//

import Foundation
import SwiftUI
internal import Combine

class EmojiMemoryGame: ObservableObject {
    
    private static let themes: [Theme] = [
        Theme(name: "Haloween", emojis: ["👻", "🎃", "🕷️", "😈", "💀", "🕸️", "🧙‍♀️", "🙀", "👹", "😱", "☠️", "🍭"], numberOfPairsOfCards: 10, color: "orange"),
        Theme(name: "Animals", emojis: ["🐶", "🐱", "🐭", "🐹", "🐰", "🦊", "🐻", "🐼", "🐨", "🐯", "🦁", "🐮"], numberOfPairsOfCards: 8, color: "green"),
        Theme(name: "Sports", emojis: ["⚽️", "🏀", "🏈", "⚾️", "🎾", "🏐", "🏉", "🎱", "🏓", "🏸", "🏒", "🏑"], numberOfPairsOfCards: 6, color: "red"),
        Theme(name: "Faces", emojis: ["😀", "😂", "🥰", "😎", "🤔", "😴", "🤯", "😱", "🥳", "😇", "🤩", "😭"], numberOfPairsOfCards: 12, color: "yellow"),
        Theme(name: "Food", emojis: ["🍎", "🍕", "🍔", "🌮", "🍦", "🍩", "🍪", "🎂", "🍓", "🍇", "🍉", "🍌"], numberOfPairsOfCards: 9, color: "pink"),
        Theme(name: "Travel", emojis: ["✈️", "🚗", "🚕", "🚙", "🚌", "🚎", "🏎️", "🚓", "🚑", "🚒", "🚐", "🚚"], numberOfPairsOfCards: 7, color: "blue")
    ]
    
    private var currentTheme: Theme
    
    @Published private var model: MemoryGame<String>
    
    init() {
        currentTheme = EmojiMemoryGame.themes.randomElement()!
        model = EmojiMemoryGame.createMemoryGame(theme: currentTheme)
    }
    
    private static func createMemoryGame(theme: Theme) -> MemoryGame<String> {
        let shuffledEmojis = theme.emojis.shuffled()
        let numberOfPairs = min(theme.numberOfPairsOfCards, theme.emojis.count)
        
        return MemoryGame(numberOfPairsOfCards: numberOfPairs) { pairIndex in
            if shuffledEmojis.indices.contains(pairIndex) {
                return shuffledEmojis[pairIndex]
            } else {
                return "⁉️"
            }
        }
    }

    
    var cards: Array<MemoryGame<String>.Card> {
        model.cards
    }
    
    var score: Int {
        model.score
    }
    
    var themeName: String {
        currentTheme.name
    }
    
    var themeColor: Color {
        switch currentTheme.color {
        case "orange": return .orange
        case "green": return .green
        case "red": return .red
        case "yellow": return .yellow
        case "pink": return .pink
        case "blue": return .blue
        default: return .gray
        }
    }
    
    // MARK: - Intents
    
    func shuffle() {
        model.shuffle()
    }
    
    func choose(_ card: MemoryGame<String>.Card) {
        model.choose(card)
    }
    
    func startNewGame() {
        currentTheme = EmojiMemoryGame.themes.randomElement()!
        model = EmojiMemoryGame.createMemoryGame(theme: currentTheme)
    }
       
}
