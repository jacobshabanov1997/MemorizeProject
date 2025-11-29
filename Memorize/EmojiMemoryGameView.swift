//
//  ContentView.swift
//  Memorize
//
//  Created by Jacob  on 04.11.2025.
//

import SwiftUI

struct EmojiMemoryGameView: View {
    var viewModel: EmojiMemoryGame
    
    let emojis = ["👻", "🎃", "🕷️", "😈", "💀", "🕸️", "🧙‍♀️", "🙀", "👹", "😱", "☠️", "🍭"]
    
    var body: some View {
            ScrollView{
                cards
            }
            .padding()
        }
    
    var cards: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 90))]) {
            ForEach(emojis.indices, id: \.self) { index in
                CardView(content: emojis[index])
                    .aspectRatio(2/3, contentMode: .fit)
            }
        }
        .foregroundColor(Color.orange)
    }
}
        

struct CardView: View {
    let content: String
    @State var isFaceUp = true
    
    var body: some View {
        ZStack {
            let base: RoundedRectangle =  RoundedRectangle(cornerRadius: 12)
            Group {
                base.fill(.white)
                base.strokeBorder(lineWidth: 2)
                Text(content).font(.largeTitle)
            }
            .opacity(isFaceUp ? 1 : 0)
            base.fill().opacity(isFaceUp ? 0 : 1)
        }
        .onTapGesture {
            isFaceUp.toggle()
        }
    }
}





#Preview {
    EmojiMemoryGameView()
}





/*
 
 @State var displayedEmojis: Array<String> = []
 
 let emojisPeople: Array<String> = ["👮🏽‍♂️", "👷🏼", "💂🏻‍♀️", "🕵️", "👨‍⚕️", "🧑🏼‍🌾", "🧑‍🍳", "🧑‍💻", "🧑‍🔧", "👨🏻‍🔬", "👨‍🚒"]
 let emojisAnimals: Array<String> = ["🐔", "🐷", "🦖", "🦧", "🦣", "🦦", "🦥", "🐏"]
 let emojisTransportation: Array<String> = ["🚙", "🚌", "🚎", "🏎️", "🚓", "🚑", "🚒", "🚐", "🛻", "🚚"]
 
 body
 
 Text("Memorize!")
     .font(.largeTitle)
 
 var themeButtons: some View {
     HStack(spacing: 20) {
         
         themeButton(
             symbol: "theatermasks.fill",
             themeName: "Halloween",
             emojis: emojisHalloween
         )
         
         themeButton(
             symbol: "person.3.fill",
             themeName: "People",
             emojis: emojisPeople
         )
         
         themeButton(
             symbol: "pawprint.fill",
             themeName: "Animals",
             emojis: emojisAnimals
         )
         
         themeButton(
             symbol: "car.fill",
             themeName: "Vehicles",
             emojis: emojisTransportation
         )
     }
 }
 
 func themeButton(symbol: String, themeName: String, emojis: Array<String>) -> some View {
     Button(action: {
         displayedEmojis = (emojis + emojis).shuffled()
     }) {
         VStack {
             Image(systemName: symbol)
                 .font(.largeTitle)
             Text(themeName)
                 .font(.caption)
         }
     }
 }
 
 */



















//            cardCountAdjuestere

//    var cardCountAdjuestere: some View {
//        HStack{
////            cardRemover
//            Spacer()
////            cardAdder
//        }
//        .imageScale(.large)
//        .font(.largeTitle)
//    }
    
//    func cardCountAdjuster(by offset: Int, symbol: String) -> some View {
//        Button(action: {
//                cardCount += offset
//        }, label: {
//            Image(systemName: symbol)
//        })
//        .disabled(cardCount + offset < 1 || cardCount + offset > emojis.count)
//    }
//
//    var cardRemover: some View {
//        cardCountAdjuster(by: -1, symbol: "rectangle.stack.badge.minus.fill")
//    }
//
//    var cardAdder: some View {
//        cardCountAdjuster(by: +1, symbol: "rectangle.stack.badge.plus.fill")
//    }
