//
//  AddItem.swift
//  TodoApp
//
//  Created by Apple on 16/10/25.
//

import SwiftUI

struct AddItem: View {
    @State  var task : String = ""
    var body: some View {
        ScrollView {
            VStack {
                TextField("Add an Item", text: $task)
                    .padding(.horizontal)
                    .frame(height:55)
                    .background(Color(#colorLiteral(red: 0.8039215803, green: 0.8039215803, blue: 0.8039215803, alpha: 1)))
                    .cornerRadius(10)
                
                Button {
                    
                } label: {
                    Text("Save".uppercased())
                        .foregroundStyle(.white)
                        .font(.headline)
                        .frame(height : 55)
                        .frame(maxWidth : .infinity)
                        .background(Color.accentColor)
                        .clipShape(.buttonBorder)
                }

            }
            .padding(14)
        }
        
        .navigationTitle("Add an Item 🖋️")
    }
}

#Preview {
    NavigationStack {
        AddItem(task: "")
    }
}
