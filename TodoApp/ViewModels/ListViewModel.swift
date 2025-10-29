//
//  ListViewModels.swift
//  TodoApp
//
//  Created by Apple on 19/10/25.
//

import Combine
import SwiftUI


class ListViewModel : ObservableObject {
    
    @Published var items : [ItemModel] = [] {
        didSet {
            saveData()
        }
    }
    
    let itemskey = "items_list"
    
    init() {
       getItems()
    }
    
    func getItems() {
        guard
              let data = UserDefaults.standard.data(forKey: itemskey) ,
              let saveditems = try? JSONDecoder().decode([ItemModel].self, from: data)
         else { return }
        self.items = saveditems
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
    
    func saveData() {
        if let encodeData = try? JSONEncoder().encode(items) {
            UserDefaults.standard.set(encodeData, forKey:  itemskey)
        }
    }
    
}
