//
//  ContentView.swift
//  EmojiCounter
//
//  Created by Thad Aldridge on 3/19/26.
//

import SwiftUI

struct ContentView: View {
    
    var body: some View {
        let emojis: [Emoji] = [
            Emoji(id: "smiley", counter: 0),
            Emoji(id: "grinning", counter: 0),
            Emoji(id: "pizza", counter: 0),
            Emoji(id: "baseball", counter: 0),
            Emoji(id: "cowboy", counter: 0),
            Emoji(id: "tiger", counter: 0)
        ]
        
        NavigationStack {
            List {
                ForEach(emojis) {emoji in
                    HStack {
                        Image(systemName: "plus")
                            .imageScale(.large)
                            .symbolVariant(.rectangle)
                            .onTapGesture {
                                emoji.counter += 1
                            }
                        Spacer()
                        Image(emoji.id)
                            .imageScale(.medium)
                        Text("Counter: \(emoji.counter)")
                        Spacer()
                        Image(systemName: "minus")
                            .imageScale(.large)
                            .symbolVariant(.rectangle)
                            .onTapGesture {
                                emoji.counter -= 1
                            }
                    }
                    
                }
                
            }
            .padding()
            .navigationTitle(Text("Emoji Counter"))
            .navigationBarTitleDisplayMode(.inline)
            .foregroundStyle(Color("theme"))
            
        }
        
            
            
    }
        
    
    
    struct Emoji: Identifiable {
        var id: String
        @State var counter : Int
    }
    
}
#Preview {
    ContentView()
}
