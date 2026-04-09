//
//  GroceryListView.swift
//  BasicList
//
//  Created by Travis Domenic Ratliff on 1/22/24.
//

import SwiftUI
import SwiftData
import Observation

struct GroceryListView: View {
    @Environment(\.modelContext) var context
    @Environment(\.colorScheme) var colorScheme
    @Bindable var categories: Category
    @Query var groceryList: [ListItem]
    @State private var showSheet = false
    @State private var showAlert = false
    @State private var alertMessage = ""
    @FocusState var isFocused: Bool
    var body: some View {
        NavigationStack {
            List {
                ForEach(categories.types, id: \.self) { type in
                    if groceryList.contains(where: { $0.type == type }) {
                        Section {
                            ForEach(groceryList.filter { $0.type == type }) { item in
                                ListItemView(listItem: item, isFocused: $isFocused)
                                    .padding(.horizontal)
                                    .listRowInsets(EdgeInsets())
                                    .swipeActions(edge: .trailing) {
                                        Button("Delete") {
                                            delete(item: item)
                                        }
                                        .tint(.red)
                                    }
                            }
                        } header: {
                            Text(type)
                        }
                    }
                }
            }
            .scrollDismissesKeyboard(.interactively)
            .navigationTitle("Shopping List")
            .toolbar {
                ToolbarItemGroup(placement: .topBarTrailing) {
                    Menu {
                        Button("New Item") {
                            showSheet.toggle()
                        }
                        Divider()
                        Button("Delete All", role: .destructive) {
                            alertMessage = "Do you want to delete all items in the grocery list?"
                            showAlert = true
                        }
                    } label: {
                        Image(systemName: "ellipsis.circle")
                    }
                }
                ToolbarItem(placement: .principal) {
                    Text("Total: \(calculateTotal(), format: .currency(code: Locale.current.currency?.identifier ?? "USD"))")
                        .padding()
                        .glassEffect()
                }
            }
            .sheet(isPresented: $showSheet) {
                AddItemView(categories: categories)
            }
            .alert(alertMessage, isPresented: $showAlert) {
                Button("Delete", role: .destructive) {
                    deleteAll()
                }
                Button("Cancel", role: .cancel) { }
            }
            .onTapGesture {
                isFocused = false
            }
        }
    }
    func delete(item: ListItem) {
        context.delete(item)
        try? context.save()
    }
    func deleteAll() {
        try? context.delete(model: ListItem.self)
        try? context.save()
    }
    func calculateTotal() -> Double {
        let total = groceryList.map(\.total).reduce(0.0, +)
        return total
    }
}

//#Preview {
//    GroceryListView(categories: Category())
//        .modelContainer(for: ListItem.self)
//}
