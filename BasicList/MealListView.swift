//
//  MealListView.swift
//  BasicList
//
//  Created by Travis Domenic Ratliff on 1/22/24.
//

import SwiftUI
import SwiftData
import Observation

struct MealListView: View {
    @Environment(\.modelContext) var context
    @State var path = NavigationPath()
    @Query var mealList: [Meal]
    @State private var showSheet = false
    @State private var showAlert = false
    var body: some View {
        NavigationStack(path: $path) {
            List {
                ForEach(mealList) { meal in
                    Button {
                        path.append(Route.mealDetail(meal: meal))
                    } label: {
                        HStack {
                            Text(meal.name)
                            Spacer()
                            Image(systemName: "chevron.right")
                        }
                    }
                    .swipeActions(edge: .trailing) {
                        Button("Delete") {
                            delete(meal: meal)
                        }
                        .tint(.red)
                    }
                }
            }
            .navigationTitle("Meals")
            .navigationDestination(for: Route.self) { route in
                switch route {
                    case .mealDetail(let meal):
                        MealDetailView(path: $path, meal: meal)
                }
            }
            .toolbar {
                ToolbarItemGroup(placement: .topBarTrailing) {
                    Menu {
                        Button("New Meal") {
                            showSheet.toggle()
                        }
                        Divider()
                        Button("Delete Meals", role: .destructive) {
                            showAlert.toggle()
                        }
                    } label: {
                        Image(systemName: "ellipsis.circle")
                    }
                }
            }
            .sheet(isPresented: $showSheet) {
                AddMealView()
            }
            .alert("Warning", isPresented: $showAlert) {
                Button("Cancel", role: .cancel) { }
                Button("Delete", role: .destructive) { deleteAll() }
            } message: {
                Text("Are you sure you want to delete all of your meals? This cannot be undone.")
            }
        }
    }
    func delete(meal: Meal) {
        context.delete(meal)
        try? context.save()
    }
    func deleteAll() {
        try? context.delete(model: Meal.self)
        try? context.save()
    }
}

//#Preview {
//    MealListView(categories: Category())
//        .modelContainer(for: Meal.self)
//}
