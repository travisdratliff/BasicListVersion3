//
//  AddCategoryView.swift
//  BasicList
//
//  Created by Travis Domenic Ratliff on 1/24/24.
//

import SwiftUI
import Observation

struct AddCategoryView: View {
    @Bindable var categories: Category
    @Environment(\.dismiss) var dismiss
    @State private var name = ""
    private var isValid: Bool {
        !name.isReallyEmpty
    }
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Name", text: $name)
                }
                Section {
                    HStack {
                        Spacer()
                        Button {
                           addCategory()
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
            .navigationTitle("Add Category")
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
    func addCategory() {
        categories.types.append(name)
        let userDefaults = UserDefaults.standard
        userDefaults.set(categories.types, forKey: "types")
        name = ""
    }
}

//#Preview {
//    AddCategoryView(categories: Category())
//}
