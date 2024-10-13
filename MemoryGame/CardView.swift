//
//  CardView.swift
//  MemoryGame
//
//  Created by Raul Chavez on 10/12/24.
//

import SwiftUI

struct CardView: View {
    let card: Card
    
    @State private var isBackSideShowing = true
    
    var body: some View {
        
        ZStack {
            ZStack {
                RoundedRectangle(cornerRadius: /*@START_MENU_TOKEN@*/25.0/*@END_MENU_TOKEN@*/)
                    .fill(isBackSideShowing ? Color.blue.gradient : Color.red.gradient)
                    .stroke(Color.black, lineWidth: 5)
                    
            }
            
            VStack {
                
                // Card type: backside vs symbol side
                Text(isBackSideShowing ? card.backSide: card.mark)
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
            .degrees(isBackSideShowing ? 180: 0),
            axis: /*@START_MENU_TOKEN@*/(x: 0.0, y: 1.0, z: 0.0)/*@END_MENU_TOKEN@*/
        )
        .animation(.easeInOut(duration: 0.4), value: isBackSideShowing)
        .onTapGesture {
            isBackSideShowing.toggle()
        }
    }
}

struct Card: Equatable {
    let backSide: String
    let mark: String
    
    static let mockedCards = [
        Card(backSide: "", mark: "🦉"),
        Card(backSide: "", mark: "🦉"),
        Card(backSide: "", mark: "🐊"),
        Card(backSide: "", mark: "🐊"),
        Card(backSide: "", mark: "🌪️"),
        Card(backSide: "", mark: "🌪️"),
    ]
    
}

#Preview {
    CardView(card: Card(backSide:"",mark: "🍕"))
}
