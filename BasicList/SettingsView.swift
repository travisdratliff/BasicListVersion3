//
//  Settings.swift
//  BasicList
//
//  Created by Travis Domenic Ratliff on 1/24/24.
//

import SwiftUI
import Observation
import SwiftData

struct SettingsView: View {
    @Environment(\.modelContext) var context
    @Bindable var categories: Category
    @Query var groceryList: [ListItem]
    @State private var isEditing = false
    @State private var showSheet = false
    @State private var showAlert = false
    @State private var alertMessage = ""
    var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach(categories.types, id: \.self) { type in
                        Text(type)
                            .swipeActions(edge: .trailing) {
                                Button("Delete") {
                                    delete(type: type)
                                }
                                .tint(.red)
                            }
                    }
                    .onMove(perform: move)
                } header: {
                    Text("")
                }
            }
            .navigationTitle("Categories")
            .toolbar {
                ToolbarItem {
                    Menu {
                        Button("Add Category") {
                            showSheet.toggle()
                        }
                        Button(isEditing ? "Stop Edit" : "Edit") {
                            isEditing.toggle()
                        }
                    } label: {
                        Image(systemName: "ellipsis.circle")
                    }
                }
            }
            .environment(\.editMode, .constant(self.isEditing ? EditMode.active : EditMode.inactive))
            .sheet(isPresented: $showSheet) {
                AddCategoryView(categories: categories)
            }
            .alert(alertMessage, isPresented: $showAlert) {
                Button("OK", role: .cancel) { }
            }
        }
        .onDisappear {
            isEditing = false
        }
    }
    func delete(type: String) {
        if !groceryList.isEmpty {
            alertMessage = "Please delete all items in the Shopping List before removing any categories."
            showAlert.toggle()
        } else {
            categories.types.removeAll { $0 == type }
            UserDefaults.standard.set(categories.types, forKey: "types")
        }
    }
    func move(from source: IndexSet, to destination: Int) {
        categories.types.move(fromOffsets: source, toOffset: destination)
        let userDefaults = UserDefaults.standard
        userDefaults.set(categories.types, forKey: "types")
    }
}

//#Preview {
//    SettingsView(categories: Category())
//}
