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
    
    private(set) var theme: Theme
    
    @Published private var model: MemoryGame<String>
    
    init(theme: Theme) {
        self.theme = theme
        model = EmojiMemoryGame.createMemoryGame(theme: theme)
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
        theme.name
    }
    
    var themeColor: Color {
        theme.color
    }
    
    // MARK: - Intents
    
    func shuffle() {
        model.shuffle()
    }
    
    func choose(_ card: MemoryGame<String>.Card) {
        model.choose(card)
    }
    
    func startNewGame() {
        model = EmojiMemoryGame.createMemoryGame(theme: theme)
    }
       
}
