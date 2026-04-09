//
//  AddItemView.swift
//  BasicList
//
//  Created by Travis Domenic Ratliff on 1/22/24.
//

import SwiftUI
import SwiftData
import Observation

struct AddItemView: View {
    @Environment(\.modelContext) var context
    @Environment(\.dismiss) var dismiss
    @Bindable var categories: Category
    @State private var name = ""
    @State private var type = ""
    private var isValid: Bool {
        !name.isReallyEmpty && !type.isEmpty
    }
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Name", text: $name)
                        .keyboardType(.default)
                    Picker("Type", selection: $type) {
                        ForEach(categories.types, id: \.self) {
                            Text($0)
                        }
                    }
                }
                Section {
                    HStack {
                        Spacer()
                        Button {
                            addItem()
                        } label: {
                            Text("Add")
                                .foregroundStyle(.primary)
                                .padding()
                                .background(
                                    RoundedRectangle(cornerRadius: 20)
                                        .fill(
                                            LinearGradient(
                                                colors: [
                                                    Color(red: 1, green: 0.7, blue: 0.68),
                                                    Color(red: 1, green: 0.41, blue: 0.38)
                                                ],
                                                startPoint: .topLeading,
                                                endPoint: .bottomTrailing)
                                        )
                                )
                        }
                        .buttonStyle(.plain)
                        .disabled(name.isReallyEmpty)
                    }
                    .listRowBackground(Color.clear)
                }
            }
            .scrollDismissesKeyboard(.interactively)
            .navigationTitle("Add Item")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "minus")
                    }
                }
            }
        }
        .onAppear {
            if let first = categories.types.first {
                type = first
            }
        }
    }
    func addItem() {
        let listItem = ListItem(name: name, type: type, picked: false)
        context.insert(listItem)
        do {
            try context.save()
        } catch {
            print(error.localizedDescription)
        }
        name = ""
        if let first = categories.types.first {
            type = first
        }
    }
}

//#Preview {
//    AddItemView(categories: Category())
//        .modelContainer(for: ListItem.self)
//}
