//
//  ListViewModels.swift
//  TodoApp
//
//  Created by Apple on 19/10/25.
//

import Combine
import SwiftUI


class ListViewModel : ObservableObject {
    
    @Published var items : [ItemModel] = []
    
    init() {
       getItems()
    }
    
    func getItems() {
        let mockData =  [ItemModel(title: "First Item", isCompleted: false),
        ItemModel(title: "Second Item", isCompleted: true),
        ItemModel(title: "Third Item", isCompleted: false)]
        items.append(contentsOf: mockData)
    }
    
    func deleteItems(_ indexSet : IndexSet) {
       items.remove(atOffsets: indexSet)
   }
   func moveItems(from: IndexSet , to : Int) {
       items.move(fromOffsets: from, toOffset: to)
   }
    func addItem(title : String) {
        let item = ItemModel(title: title, isCompleted: false)
        items.append(item)
    }
    func updateItem(item : ItemModel) {
        if let index = items.firstIndex(where: {$0.id == item.id}) {
            items[index] = item.updateCompletion()
        }
    }
    
}
