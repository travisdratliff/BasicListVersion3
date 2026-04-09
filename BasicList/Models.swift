//
//  Models and Extensions.swift
//  BasicList
//
//  Created by Travis Domenic Ratliff on 1/22/24.
//

import Foundation
import SwiftData
import SwiftUI

@Model
class ListItem: Hashable {
    var id = UUID()
    @Attribute(.unique) var name: String
    var type: String
    var picked: Bool
    var price = 0.0
    var amount = 0
    var total: Double {
        price * Double(amount)
    }
    init(name: String, type: String, picked: Bool) {
        self.name = name
        self.type = type
        self.picked = picked
    }
}

@Model
class Meal {
    var id = UUID()
    struct Ingredient: Identifiable, Codable, Hashable {
        var id = UUID()
        var name: String
        var type: String
    }
    @Attribute(.unique) var name: String
    var ingredients: [Ingredient]
    init(name: String, ingredients: [Ingredient]) {
        self.name = name
        self.ingredients = ingredients
    }
}

@Observable
class Category {
    var types = [String]()
    init() {
        let saved = UserDefaults.standard.object(forKey: "types") as? [String]
        self.types = saved ?? ["Shelf", "Cold", "Frozen"]
    }
}

