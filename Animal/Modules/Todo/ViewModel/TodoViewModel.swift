//
//  TodoViewModel.swift
//  Animal
//
//  Created by Angshuman on 16/01/26.
//

import SwiftUI
import Combine
import SwiftData

protocol TodoViewModelProtocol: ObservableObject {
    func addItem(title: String, desc: String,_ context: ModelContext)
    func updateItem(item: TodoItem, title: String?, desc: String?, status: ItemStatus?)
    func deleteItem(item: TodoItem, _ context: ModelContext)
}

class TodoViewModel: TodoViewModelProtocol {
    func addItem(title: String, desc: String, _ context: ModelContext) {
        let item = TodoItem(title: title, desc: desc)
        context.insert(item)
    }
    
    func updateItem(item: TodoItem, title: String?, desc: String?, status: ItemStatus?) {
        if let title { item.title = title }
        if let desc { item.desc = desc }
        if let status { item.status = status }
    }
    
    func deleteItem(item: TodoItem, _ context: ModelContext) {
        context.delete(item)
    }
}
