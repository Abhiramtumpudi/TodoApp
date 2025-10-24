//
//  TodoAppApp.swift
//  TodoApp
//
//  Created by Apple on 16/10/25.
//

import SwiftUI

@main
struct TodoAppApp: App {
    
    @StateObject var itemViewModel : ListViewModel = ListViewModel()
    
    var body: some Scene {
        WindowGroup {
            
            NavigationStack {
                ListView()
            }
            .environmentObject(itemViewModel)
            
        }
    }
}
