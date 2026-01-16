//
//  AnimalApp.swift
//  Animal
//
//  Created by Angshuman on 15/01/26.
//

import SwiftUI
import SwiftData

@main
struct AnimalApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                TodoView()
            }
        }
        .modelContainer(for: TodoItem.self)
    }
}
