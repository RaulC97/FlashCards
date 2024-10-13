//
//  ContentView.swift
//  MemoryGame
//
//  Created by Raul Chavez on 10/7/24.
//

import SwiftUI

struct ContentView: View {
    @State private var cards: [Card] = Card.mockedCards
        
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
            .padding(.top,20)
                
            ScrollView {
                LazyVGrid(columns: columns, spacing: 20) {
                    ForEach(0..<cards.count, id: \.self) { index in
                        CardView(card: cards[index])
                    }
                }
                .padding(.horizontal)
                .padding(.top)
            }
            .frame(maxHeight: 500)
            .padding(.top,20)
                

                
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
}

#Preview {
    ContentView()
}
