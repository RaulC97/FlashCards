//
//  ContentView.swift
//  MemoryGame
//
//  Created by Raul Chavez on 10/7/24.
//

import SwiftUI

struct ContentView: View {
    @State private var cards: [Card] = Card.mockedCards.shuffled()
    @State private var selectedCardIndices: [Int] = []
        
    let columns = [
        GridItem(.adaptive(minimum: 100))
    ]
    var body: some View {
        VStack {
            HStack (spacing:70){
                Button("Choose Size") {
                        // Action
                }
                .frame(width: 150) // Set a specific width
                .padding(.vertical, 15)
                .background(Color.orange)
                .foregroundColor(.white)
                .cornerRadius(20)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.black, lineWidth: 2))
                    
                Button("Rest Game"){
                    resetGame()
                }
                .frame(width: 100)
                .padding()
                .background(Color.green)
                .foregroundColor(.white)
                .cornerRadius(20)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.black,
                                lineWidth: 2)
                )
            }
            .padding(.top,10)
                
            ScrollView {
                LazyVGrid(columns: columns, spacing: 20) {
                    ForEach(0..<cards.count, id: \.self) { index in
                        CardView(card: cards[index]) {
                            selectCard(at: index)
                        }
                    }
                }
                .padding(.horizontal)
                .padding(.top)
            }
            .frame(maxHeight: 560)
            .padding(.top,5)
                

                
            Spacer()
            
            HStack (spacing:30){
                Text("Raul Chavez")
                Text("Z23688680")
            }
            .font(.title)
            .bold()
            .padding()
        }
    }
    private func selectCard(at index: Int) {
        guard !cards[index].isMatched && !cards[index].isSelected else { return }
        
                
        if selectedCardIndices.count < 2 {
            cards[index].isSelected = true
            selectedCardIndices.append(index)
            
            if selectedCardIndices.count == 2 {
                checkForMatch()
            }
        }
    }
    private func checkForMatch() {
        let firstIndex = selectedCardIndices[0]
        let secondIndex = selectedCardIndices[1]
        
        if cards[firstIndex].mark == cards[secondIndex].mark {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                cards[firstIndex].isMatched = true
                cards[secondIndex].isMatched = true
            }
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            self.cards[firstIndex].isSelected = false
            self.cards[secondIndex].isSelected = false
            self.selectedCardIndices = []
        }
        
    }
    
    func resetGame(){
        cards = Card.mockedCards.shuffled()
    }
}

#Preview {
    ContentView()
}
