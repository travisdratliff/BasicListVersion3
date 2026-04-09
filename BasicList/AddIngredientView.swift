//
//  AddIngredientView.swift
//  BasicList
//
//  Created by Travis Domenic Ratliff on 1/22/24.
//

import SwiftUI
import SwiftData
import Observation

struct AddIngredientView: View {
    @Bindable var meal: Meal
    @Environment(\.modelContext) var context
    @Environment(\.dismiss) var dismiss
    @State private var name = ""
    @State private var type = "Shelf"
    let types = ["Shelf", "Cold", "Frozen"]
    private var isValid: Bool {
        !name.isReallyEmpty && !type.isEmpty
    }
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Name", text: $name)
                    Picker("Type", selection: $type) {
                        ForEach(types, id: \.self) {
                            Text($0).tag($0)
                        }
                    }
                }
                Section {
                    HStack {
                        Spacer()
                        Button {
                            addIngredient()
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
            .navigationTitle("Add Ingredient")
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
    }
    func addIngredient() {
        let ingredient = Meal.Ingredient(name: name, type: type)
        meal.ingredients.append(ingredient)
        name = ""
        type = "Shelf"
        try? context.save()
    }
}

//#Preview {
//    do {
//        let config = ModelConfiguration(isStoredInMemoryOnly: true)
//        let container = try ModelContainer(for: Meal.self, configurations: config)
//        let mealExample = Meal(name: "meal", ingredients: [])
//        return AddIngredientView(meal: mealExample)
//            .modelContainer(container)
//    } catch {
//        fatalError()
//    }
//}
