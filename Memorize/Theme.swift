import Foundation
import SwiftUI

struct RGBA: Codable, Equatable, Hashable {
    let red: Double
    let green: Double
    let blue: Double
    let alpha: Double
}

extension Color {
    init(rgba: RGBA) {
        self.init(.sRGB ,red: rgba.red, green: rgba.green, blue: rgba.blue, opacity: rgba.alpha)
    }
}

extension RGBA {
    init(color: Color) {
        var red: CGFloat = 0
        var green: CGFloat = 0
        var blue: CGFloat = 0
        var alpha: CGFloat = 0
        UIColor(color).getRed(&red, green: &green, blue: &blue, alpha: &alpha)
        self.init(red: Double(red), green: Double(green), blue: Double(blue), alpha: Double(alpha))
    }
}

struct Theme: Identifiable, Codable, Hashable {
    var name: String
    var emojis: [String]
    var numberOfPairsOfCards: Int
    var rgba: RGBA
    var id = UUID()
    
    var color: Color {
        Color(rgba: rgba)
    }
}
    
extension Theme {
    static let builtins: [Theme] = [
        Theme(name: "Halloween", emojis: ["👻","🎃","🕷️","😈","💀","🕸️","🧙‍♀️","🙀","👹","😱","☠️","🍭"], numberOfPairsOfCards: 10, rgba: RGBA(color: .orange)),
        Theme(name: "Animals", emojis: ["🐶","🐱","🐭","🐹","🐰","🦊","🐻","🐼","🐨","🐯","🦁","🐮"], numberOfPairsOfCards: 8, rgba: RGBA(color: .green)),
        Theme(name: "Sports", emojis: ["⚽️","🏀","🏈","⚾️","🎾","🏐","🏉","🎱","🏓","🏸","🏒","🏑"], numberOfPairsOfCards: 6, rgba: RGBA(color: .red)),
        Theme(name: "Faces", emojis: ["😀","😂","🥰","😎","🤔","😴","🤯","😱","🥳","😇","🤩","😭"], numberOfPairsOfCards: 12, rgba: RGBA(color: .yellow)),
        Theme(name: "Food", emojis: ["🍎","🍕","🍔","🌮","🍦","🍩","🍪","🎂","🍓","🍇","🍉","🍌"], numberOfPairsOfCards: 9, rgba: RGBA(color: .pink)),
        Theme(name: "Travel", emojis: ["✈️","🚗","🚕","🚙","🚌","🚎","🏎️","🚓","🚑","🚒","🚐","🚚"], numberOfPairsOfCards: 7, rgba: RGBA(color: .blue))
    ]
}

extension Array where Element: Hashable {
    func uniqued() -> [Element] {
        var seen = Set<Element>()
        return filter { seen.insert($0).inserted }
    }
}
