//
//  CardView.swift
//  MemoryGame
//
//  Created by Raul Chavez on 10/12/24.
//

import SwiftUI

struct CardView: View {
    let card: Card
    let action: () -> Void
    
    @State private var isBackSideShowing = true
    
    var body: some View {
        
        ZStack {
            ZStack {
                RoundedRectangle(cornerRadius: /*@START_MENU_TOKEN@*/25.0/*@END_MENU_TOKEN@*/)
                    .fill(card.isSelected ? Color.green.gradient : Color.blue.gradient)
                    .stroke(Color.black, lineWidth: 5)
                    
            }
            
            VStack {
                
                // Card type: backside vs symbol side
                Text(card.isSelected ? card.mark: card.backSide)
                    .bold()
                    
                
                Rectangle()
                    .frame(height: 1)
            
            }
            .foregroundStyle(.white)
            .padding()
            .font(.system(size: 60))
        }
        .frame(width:110, height: 200)
        .rotation3DEffect(
            .degrees(card.isSelected ? 180: 0),
            axis: /*@START_MENU_TOKEN@*/(x: 0.0, y: 1.0, z: 0.0)/*@END_MENU_TOKEN@*/
        )
        .animation(.easeInOut(duration: 0.4), value: card.isSelected)
        .opacity(card.isMatched ? 0 : 1)
        .onTapGesture(perform: action)
    }
}

struct Card: Equatable {
    let backSide: String
    let mark: String
    var isSelected: Bool = false
    var isMatched: Bool = false
    
    static let mockedCards = [
        Card(backSide: "", mark: "🦉"),
        Card(backSide: "", mark: "🦉"),
        Card(backSide: "", mark: "🐊"),
        Card(backSide: "", mark: "🐊"),
        Card(backSide: "", mark: "🌪️"),
        Card(backSide: "", mark: "🌪️"),
        Card(backSide: "", mark: "🌴"),
        Card(backSide: "", mark: "🌴"),
        Card(backSide: "", mark: "🐬"),
        Card(backSide: "", mark: "🐬"),
        Card(backSide: "", mark: "🎓"),
        Card(backSide: "", mark: "🎓"),
        Card(backSide: "", mark: "☀️"),
        Card(backSide: "", mark: "☀️"),
        Card(backSide: "", mark: "🐢"),
        Card(backSide: "", mark: "🐢"),
        Card(backSide: "", mark: "🏖️"),
        Card(backSide: "", mark: "🏖️"),
        Card(backSide: "", mark: "💰"),
        Card(backSide: "", mark: "💰"),

    ]
    
}

#Preview {
    CardView(card: Card(backSide:"",mark: "🍕"), action: {})
}
