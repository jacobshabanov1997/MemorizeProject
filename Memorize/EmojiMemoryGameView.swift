//
//  ContentView.swift
//  Memorize
//
//  Created by Jacob  on 04.11.2025.
//

import SwiftUI

struct EmojiMemoryGameView: View {
    @ObservedObject var viewModel: EmojiMemoryGame
    
    var body: some View {
        VStack {
            Text(viewModel.themeName)
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text("Score: \(viewModel.score)")
                .font(.title2)
                .foregroundColor(viewModel.themeColor)
            
            Spacer()
            
            // Карты
            ScrollView(showsIndicators: false) {
                cards
                    .animation(.default, value: viewModel.cards)
            }
            
            Spacer()
            
            // Кнопки управления
            HStack {
                Button("New Game") {
                    viewModel.startNewGame()
                }
                .font(.headline)
                
                Spacer()
                
                Button("Shuffle") {
                    viewModel.shuffle()
                }
                .font(.headline)
            }
            .padding(.horizontal)
        }
        .padding()
    }
    
    var cards: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 85), spacing: 0)], spacing: 0) {
            ForEach(viewModel.cards) { card in
                CardView(card)
                    .aspectRatio(2/3, contentMode: .fit)
                    .padding(4)
                    .onTapGesture {
                        viewModel.choose(card)
                    }
            }
        }
        .foregroundColor(viewModel.themeColor) // Цвет из темы!
    }
}

struct CardView: View {
    let card: MemoryGame<String>.Card
    
    init(_ card: MemoryGame<String>.Card) {
        self.card = card
    }
    
    var body: some View {
        ZStack {
            let base: RoundedRectangle = RoundedRectangle(cornerRadius: 12)
            Group {
                base.fill(.white)
                base.strokeBorder(lineWidth: 2)
                Text(card.content)
                    .font(.system(size: 200))
                    .minimumScaleFactor(0.01)
                    .aspectRatio(1, contentMode: .fit)
            }
            .opacity(card.isFaceUp ? 1 : 0)
            base.fill()
                .opacity(card.isFaceUp ? 0 : 1)
        }
        .opacity(card.isFaceUp || !card.isMatched ? 1 : 0)
    }
}

//struct EmojiMemoryGameView_Previews: PreviewProvider {
//    static var previews: some View {
//        EmojiMemoryGameView(viewModel: EmojiMemoryGame())
//    }   
//}

