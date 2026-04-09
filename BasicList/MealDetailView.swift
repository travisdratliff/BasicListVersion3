//
//  MealDetailView.swift
//  BasicList
//
//  Created by Travis Domenic Ratliff on 1/22/24.
//

import SwiftUI
import SwiftData
import Observation

struct MealDetailView: View {
    @Binding var path: NavigationPath
    @Bindable var meal: Meal
//    @Bindable var categories: Category
    @Environment(\.modelContext) var context
    @Environment(\.colorScheme) var colorScheme
    @State private var alertMessage = ""
    @State private var showSheet = false
    @State private var showAlert = false
    let types = ["Shelf", "Cold", "Frozen"]
    var body: some View {
        List {
            ForEach(types, id: \.self) { type in
                Section {
                    ForEach(meal.ingredients.filter { $0.type == type }) { ingredient in
                        Text(ingredient.name)
                            .swipeActions(edge: .trailing) {
                                Button("Delete") {
                                    meal.ingredients.removeAll { $0.id == ingredient.id }
                                }
                                .tint(.red)
                            }
                    }
                } header: {
                    Text(type)
                }
            }
        }
        .navigationTitle(meal.name)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button {
                    path.removeLast()
                } label: {
                    Image(systemName: "arrow.turn.up.left")
                }
            }
            ToolbarItem(placement: .topBarTrailing) {
                Menu {
                    Button("New Ingredient") {
                        showSheet.toggle()
                    }
                    Divider()
                    Button("Export to Shopping List", role: .confirm) {
                        export()
                    }
                } label: {
                    Image(systemName: "ellipsis.circle")
                }
            }
        }
        .sheet(isPresented: $showSheet) {
            AddIngredientView(meal: meal)
        }
        .alert(alertMessage, isPresented: $showAlert) {
            Button("OK", role: .cancel) {
                path.removeLast()
            }
        }
    }
    func export() {
        for ingredient in meal.ingredients {
            let listItem = ListItem(name: ingredient.name, type: ingredient.type, picked: false)
            context.insert(listItem)
            try? context.save()
        }
        if meal.ingredients.isEmpty {
            showAlert = true
            alertMessage = "You need to add ingredients!"
        } else {
            showAlert = true
            alertMessage = "Ingredients added to grocery list!"
        }
    }
}

//#Preview {
//    do {
//        let config = ModelConfiguration(isStoredInMemoryOnly: true)
//        let container = try ModelContainer(for: Meal.self, configurations: config)
//        let mealExample = Meal(name: "meal", ingredients: [])
//        return MealDetailView(meal: mealExample, categories: Category())
//            .modelContainer(container)
//    } catch {
//        fatalError()
//    }
//}
