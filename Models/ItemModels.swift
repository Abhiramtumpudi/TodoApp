//
//  ModelItem.swift
//  TodoApp
//
//  Created by Apple on 16/10/25.
//

import Foundation

struct ItemModels : Identifiable {
    
    let id    = UUID().uuidString
    let title : String
    let isCompleted : Bool
    
}
