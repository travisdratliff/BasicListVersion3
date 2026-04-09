//
//  ListItemView.swift
//  BasicList
//
//  Created by Travis Domenic Ratliff on 1/22/24.
//

import SwiftUI
import SwiftData

struct ListItemView: View {
    @Bindable var listItem: ListItem
    var isFocused: FocusState<Bool>.Binding
    var body: some View {
        HStack {
            Text(listItem.name)
            Spacer()
            TextField("Price", value: $listItem.price, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                .frame(width: 75)
                .keyboardType(.decimalPad)
                .textFieldStyle(.roundedBorder)
                .focused(isFocused)
            Text("x")
            TextField("Amount", value: $listItem.amount, format: .number)
                .frame(width: 40)
                .keyboardType(.numberPad)
                .textFieldStyle(.roundedBorder)
                .focused(isFocused)
            Button {
                listItem.picked.toggle()
            } label: {
                Image(systemName: listItem.picked ? "checkmark.circle.fill" : "circle")
                    .font(.title)
                    .foregroundStyle(
                        .linearGradient(
                            colors: [
                                Color(red: 1, green: 0.7, blue: 0.68),
                                Color(red: 1, green: 0.41, blue: 0.38)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing)
                    )
            }
            .buttonStyle(.borderless)
        }
//        .onTapGesture {
//            focus.wrappedValue = false
//        }
    }
}

//#Preview {
//    do {
//        let config = ModelConfiguration(isStoredInMemoryOnly: true)
//        let container = try ModelContainer(for: ListItem.self, configurations: config)
//        let example = ListItem(name: "food", type: "Cold", picked: false/*, price: 0.0, amount: 1*/)
//        return ListItemView(listItem: example)
//            .modelContainer(container)
//    } catch {
//        fatalError()
//    }
//}
