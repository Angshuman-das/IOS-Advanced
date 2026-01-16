//
//  TodoModel.swift
//  Animal
//
//  Created by Angshuman on 16/01/26.
//
import Foundation
import SwiftData
import SwiftUI

enum ItemStatus: String, Codable {
    case pending
    case inProgress
    case completed
    
    var iconName: String {
        switch self {
        case .pending:
            return "circle"
        case .inProgress:
            return "checkmark.circle.fill"
        case .completed:
            return "clock.arrow.circlepath"
        }
    }
    
    var tintColor: Color {
        switch self {
        case .pending:
            return .gray
        case .inProgress:
            return .orange
        case .completed:
            return .green
        }
    }
    
    var title: String {
        switch self {
        case .pending:
            return "Start"
        case .inProgress:
            return "In Progress"
        case .completed:
            return "Completed"
        }
    }
}

@Model
final class TodoItem: Identifiable {
    @Attribute(.unique)
    var id: String
    
    var title: String
    var desc: String
    var status: ItemStatus
    var createdAt: Date
    
    init(title: String,
         desc: String,
         status: ItemStatus = .pending,
         createdAt: Date = Date()
    ) {
        self.id = UUID().uuidString
        self.title = title
        self.desc = desc
        self.status = status
        self.createdAt = createdAt
    }
}
