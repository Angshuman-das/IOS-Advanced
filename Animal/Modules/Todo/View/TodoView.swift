//
//  TodoView.swift
//  Animal
//
//  Created by Angshuman on 16/01/26.
//

import SwiftUI
import SwiftData

struct TodoView<VM: TodoViewModelProtocol>: View {
    @Environment(\.modelContext) var context
    
    @Query(sort: \TodoItem.createdAt, order: .reverse)
    private var items: [TodoItem]
    
    @StateObject var viewModel: VM
    @State var shouldPresentAddAlert: Bool = false
    @State var title: String = ""
    @State var desc: String = ""
    
    init(viewModel: VM = TodoViewModel()) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    
    var body: some View {
        ZStack {
            listView()
            bottomButtonView()
        }
        .navigationTitle("Todo")
        .alert("Test", isPresented: $shouldPresentAddAlert) {
            TextField("title", text: $title)
            TextField("desc", text: $desc)
            
            HStack {
                Button("Add") {
                    viewModel.addItem(title: title, desc: desc, context)
                }
                
                Button("Cancel", role: .cancel) {
                    shouldPresentAddAlert = false   // ✅ close alert
                    title = ""
                    desc = ""
                }
            }
        }
    }
}

extension TodoView {
    func listView() -> some View {
        VStack {
            List(items, id: \.self) { item in
                listItem(item: item)
                    .frame(height: 52)
                    .listRowBackground(
                        item.status.tintColor
                    )
                    .swipeActions(allowsFullSwipe: false) {
                        Button(role: .destructive) {
                            viewModel.deleteItem(item: item, context)
                        }
                        
                        Button {
                            viewModel.updateItem(item: item, title: nil, desc: nil, status: item.status)
                        } label: {
                            Label {
                                Text(item.status.title)
                            } icon: {
                                Image(systemName: item.status.iconName)
                                    .foregroundColor(.white)
                            }
                        }
                    }
            }
            .listStyle(.plain)
        }
    }
    
    func listItem(item: TodoItem) -> some View {
        VStack(alignment: .leading) {
            Text(item.title)
                .font(.title2)
                .bold()
            
            Text(item.desc)
                .font(.callout)
        }
    }
    
    func bottomButtonView() -> some View {
        VStack {
           Spacer()
           
            HStack {
                Spacer()
                
                Button {
                   shouldPresentAddAlert = true
                } label: {
                    Image(systemName: "plus")
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(.white)
                        .frame(width: 44, height: 44)
                        .background(Circle().fill(Color.blue))
                }
                .padding()
            }
        }
    }
    
    func listRowBackgroundColor(_ status: ItemStatus) -> some View {
        switch status {
        case .pending:
            return Color.white
        case .inProgress:
            return Color.blue
        case .completed:
            return Color.green
        }
    }
}

extension TodoView {
    
}

#Preview {
    TodoView()
        .modelContainer(previewContainer())
}

@MainActor
func previewContainer() -> ModelContainer {
    let schema = Schema([TodoItem.self])
    let configuration = ModelConfiguration(
        schema: schema,
        isStoredInMemoryOnly: true
    )

    let container = try! ModelContainer(
        for: schema,
        configurations: [configuration]
    )

    let context = container.mainContext

    // Seed preview data
    context.insert(TodoItem(title: "Buy groceries", desc: "Milk, eggs", status: .pending))
    context.insert(TodoItem(title: "Learn SwiftData", desc: "Preview setup", status: .inProgress))
    context.insert(TodoItem(title: "Workout", desc: "30 mins cardio", status: .completed))

    return container
}
