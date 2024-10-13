//
//  ContentView.swift
//  MemoryGame
//
//  Created by Raul Chavez on 10/7/24.
//

import SwiftUI

struct ContentView: View {
    @State private var cards: [Card] = []
    @State private var selectedCardIndices: [Int] = []
    @State private var numberOfPairs: Int = 3
    @State private var gameId: UUID = UUID()
    @State private var wins: Int = 0
    @State private var streak: Int = 0
    
    let columns = [
        GridItem(.adaptive(minimum: 100))
    ]
    
    var body: some View {
        VStack() {
            HStack(spacing:70) {
                Menu {
                    Button("3 Pairs") { numberOfPairs = 3 }
                    Button("6 Pairs") { numberOfPairs = 6 }
                    Button("10 Pairs") { numberOfPairs = 10 }
                } label: {
                    Text("Choose a size")
                        .frame(width: 150, height: 50)
                        .background(Color.orange)
                        .foregroundColor(.black)
                        .cornerRadius(20)
                        .font(.title3)
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(Color.black, lineWidth: 2)
                        )
                }
                .onChange(of: numberOfPairs) { _ in
                    updateGame()
                }
                
                Button("Reset Game") {
                    updateGame()
                }
                .frame(width: 120, height: 20)
                .padding()
                .background(Color.green)
                .foregroundColor(.black)
                .cornerRadius(20)
                .font(.title3)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.black,
                                lineWidth: 2)
                )
            }
            .padding(.top, 10)
            .padding(.bottom,10)
            
            ScrollView {
                LazyVGrid(columns: columns, spacing: 20) {
                    ForEach(cards.indices, id: \.self) { index in
                        CardView(card: cards[index]) {
                            selectCard(at: index)
                        }
                    }
                }
                .padding(.horizontal)
                .padding(.vertical, 20)
            }
            .frame(maxHeight: 560)
            .padding(.top, 5)
            .id(gameId)
            .background(Color.white.opacity(0.6))
            
            HStack(spacing: 80) {
                HStack {
                    Text("Wins")
                    Text("\(wins)")

                }
                HStack {
                    Text("Streak")
                    Text("\(streak)")
                }
            }
            .padding()
            .font(.title)
            
            Spacer()
            
            HStack (spacing:30){
                Text("Raul Chavez")
                Text("Z23688680")
            }
            .font(.title)
            .bold()
            .padding()
        }
        .onAppear {
            updateGame()
        }
        .background(Color.yellow.opacity(0.8))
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
                streak += 1
                checkForWin()
            }
        } else {
            streak = 0
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            self.cards[firstIndex].isSelected = false
            self.cards[secondIndex].isSelected = false
            self.selectedCardIndices = []
        }
        
    }
    
    private func checkForWin() {
        if cards.allSatisfy({ $0.isMatched }) {
            wins += 1
        }
    }
    
    private func updateGame() {
        let numberOfCards = numberOfPairs * 2
        cards = Array(Card.mockedCards.prefix(numberOfCards))
        cards.shuffle()
        selectedCardIndices = []
        gameId = UUID()
        streak = 0
        
    
    }
}

#Preview {
    ContentView()
}
