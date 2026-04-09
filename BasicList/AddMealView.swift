//
//  AddMealView.swift
//  BasicList
//
//  Created by Travis Domenic Ratliff on 1/22/24.
//

import SwiftUI
import SwiftData
import Observation

struct AddMealView: View {
    @Environment(\.modelContext) var context
    @Environment(\.dismiss) var dismiss
    @State private var mealName = ""
    private var isValid: Bool {
        !mealName.isReallyEmpty
    }
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Name", text: $mealName)
                }
                Section {
                    HStack {
                        Spacer()
                        Button {
                            addMeal()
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
                        .disabled(mealName.isReallyEmpty)
                    }
                    .listRowBackground(Color.clear)
                }
            }
            .scrollDismissesKeyboard(.interactively)
            .navigationTitle("New Meal")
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
    func addMeal() {
        let meal = Meal(name: mealName, ingredients: [])
        context.insert(meal)
        try? context.save()
        mealName = ""
    }
}

//#Preview {
//    AddMealView()
//        .modelContainer(for: Meal.self)
//}
