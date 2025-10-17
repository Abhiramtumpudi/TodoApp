//
//  ListView.swift
//  TodoApp
//
//  Created by Apple on 16/10/25.
//

import SwiftUI

struct ListView: View {
    
    let items : [ItemModels] = [
        ItemModels(title: "First Item", isCompleted: false),
        ItemModels(title: "Second Item", isCompleted: true),
        ItemModels(title: "First Item", isCompleted: false)
    ]
    
    var body: some View {
            
            List(items) {  item in
                HStack {
                    Image(systemName: item.isCompleted ? "checkmark.circle" : "circle")
                        .foregroundStyle(item.isCompleted ? .green : .red)
                    Text(item.title)
                }
                
            }
            
            .listStyle(.plain)
            .navigationTitle("TodoList📝")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    EditButton()
                }
                ToolbarItem(placement: .topBarTrailing) {
                    NavigationLink("Add", destination: AddItem())
                }
            }
        }
    }



#Preview {
    NavigationView{
        ListView()
    }
}
