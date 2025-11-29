import Foundation

struct Theme {
    let name: String
    let emojis: [String]
    let numberOfPairsOfCards: Int
    let color: String
    
    init(name: String, emojis: [String], numberOfPairsOfCards: Int, color: String) {
        self.name = name
        self.emojis = emojis
        self.numberOfPairsOfCards = numberOfPairsOfCards
        self.color = color
    }
}
    
