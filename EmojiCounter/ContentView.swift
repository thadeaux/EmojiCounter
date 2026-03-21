//
//  ContentView.swift
//  EmojiCounter
//
//  Created by Thad Aldridge on 3/19/26.
//

import SwiftUI

struct ContentView: View {
   
    var body: some View {
       
        NavigationStack {
            List {
                let emojis = [
                    Emoji(id: "smiley"),
                    Emoji(id: "grinning"),
                    Emoji(id: "pizza"),
                    Emoji(id: "baseball"),
                    Emoji(id: "cowboy"),
                    Emoji(id: "tiger")
                ]
                
                ForEach(emojis) {emoji in
                    ListItem(emoji:emoji.id)
                }
                
            }
            .padding()
            .navigationTitle(Text("Emoji Counter"))
            .navigationBarTitleDisplayMode(.inline)
            .foregroundStyle(Color("theme"))
            
        }
        
            
            
    }
        
    
    
    struct ListItem: View {
        @State var counter : Int = 0
        var emoji : String
        
        var body: some View {
            HStack {
                Image(systemName: "plus")
                    .imageScale(.large)
                    .symbolVariant(.rectangle)
                    .onTapGesture {
                        counter += 1
                    }
                Spacer()
                Image(emoji)
                    .imageScale(.medium)
                Text("Counter: \(counter)")
                Spacer()
                Image(systemName: "minus")
                    .imageScale(.large)
                    .symbolVariant(.rectangle)
                    .onTapGesture {
                        counter -= 1
                    }
            }
        }
          
    }
    struct Emoji: Identifiable {
        var id: String
    }
       
    }
    
#Preview {
    ContentView()
}
