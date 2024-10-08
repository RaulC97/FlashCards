//
//  ContentView.swift
//  MemoryGame
//
//  Created by Raul Chavez on 10/7/24.
//

import SwiftUI

struct ContentView: View {
    let data = (1...100).map { "Item \($0)"}
    
    let columns = [
        GridItem(.adaptive(minimum: 80))
    ]
    var body: some View {
        VStack {
            HStack (spacing:30){
                Button("Reset Game") {
                        // Action
                }
                .frame(width: 150) // Set a specific width
                .padding(.vertical, 15)
                .background(Color.green)
                .foregroundColor(.white)
                .cornerRadius(20)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.black, lineWidth: 2))
                    
                Button("Choose Size"){
                    
                }
                .frame(width: 150)
                .padding()
                .background(Color.orange)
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
                    ForEach(data, id: \.self) { item in
                            Text(item)
                    }
                }
                .padding(.horizontal)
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
