//
//  ContentView.swift
//  BasicList
//
//  Created by Travis Domenic Ratliff on 1/22/24.
//

import SwiftUI
import SwiftData
import Observation 

struct ContentView: View {
    @State private var categories = Category()
    @State var selectedTab = 1
    var body: some View {
        TabView(selection: $selectedTab) {
            Tab("Shopping List", systemImage: "list.bullet.clipboard", value: 1) {
                GroceryListView(categories: categories)
            }
            Tab("Meals", systemImage: "takeoutbag.and.cup.and.straw", value: 2) {
                MealListView()
            }
            Tab("Categories", systemImage: "list.bullet.badge.ellipsis", value: 3) {
                SettingsView(categories: categories)
            }
        }
        .accentColor(.primary) 
    }
}

//#Preview {
//    ContentView()
//        .modelContainer(for: [ListItem.self, Meal.self])
//}
