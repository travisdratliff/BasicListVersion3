//
//  BasicListApp.swift
//  BasicList
//
//  Created by Travis Domenic Ratliff on 4/6/26.
//

import SwiftUI
import SwiftData

@main
struct BasicListApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: [ListItem.self, Meal.self])
        }
    }
}
