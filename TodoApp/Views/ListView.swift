//
//  ListView.swift
//  TodoApp
//
//  Created by Apple on 16/10/25.
//

import SwiftUI

struct ListView: View {

    @EnvironmentObject var listViewModel : ListViewModel
    
    var body: some View {
        
        List {
            ForEach(listViewModel.items) { item in
                ListRowView(item: item)
                    .onTapGesture {
                        withAnimation {
                            listViewModel.updateItem(item: item)
                        }
                    }
            }
            .onDelete(perform: listViewModel.deleteItems)
            .onMove(perform: listViewModel.moveItems)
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
    .environmentObject(ListViewModel())
}
