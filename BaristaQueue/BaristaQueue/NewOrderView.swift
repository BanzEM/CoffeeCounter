import SwiftUI

/// The form for taking a new order. It's shown as a sheet from ContentView.
struct NewOrderView: View {
    /// Closures as properties.
    /// NewOrderView doesn't know about OrderQueue at all. Whoever shows this screen passes in a
    /// closure, and we call it when Save is tapped. It returns false if the order wasn't valid.
    let onSave: (String, Drink, DrinkSize, MilkChoice, Int) -> Bool

    @Environment(\.dismiss) private var dismiss

    @State private var name = ""
    @State private var drink: Drink = .latte
    @State private var size: DrinkSize = .medium
    @State private var milk: MilkChoice = .whole
    @State private var extraShots = 0
    @State private var promoText = ""
    @State private var showError = false

    var body: some View {
        NavigationStack {
            Form {
                Section("Customer") {
                    TextField("Custmer name", text: $name)
                }

                Section("Drink") {
                    Picker("Drink", selection: $drink) {
                        ForEach(Drink.allCases) { drink in
                            Text(drink.rawValue).tag(drink)
                        }
                    }

                    Picker("Size", selection: $size) {
                        ForEach(DrinkSize.allCases) { size in
                            Text(size.rawValue).tag(size)
                        }
                    }
                    .pickerStyle(.segmented)

                    Picker("Choose you're milk", selection: $milk) {
                        ForEach(MilkChoice.allCases) { milk in
                            Text(milk.rawValue).tag(milk)
                        }
                    }
                    .disabled(!drink.canHaveMilk)

                    Stepper("Extra shots: \(extraShots)", value: $extraShots, in: 0...6)
                }

                Section("Price") {
                    TextField("Promo code (optional)", text: $promoText)
                        .textInputAutocapitalization(.characters)
                        .autocorrectionDisabled()

                    // discountRule gives back a FUNCTION. We store it in a constant, then call it.
                    let fullPrice = price(of: drink, size: size, milk: milk, extraShots: extraShots)
                    let applyDiscount = discountRule(for: promoText)

                    HStack {
                        Text("To pay")
                        Spacer()
                        Text(applyDiscount(fullPrice), format: .currency(code: "USD"))
                    }
                }

                if showError {
                    Section {
                        Text("Somthing is wrong with this order. Check the name, the milk and the extra shots.")
                            .foregroundStyle(.red)
                    }
                }
            }
            .navigationTitle("New order")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        if onSave(name, drink, size, milk, extraShots) {
                            dismiss()
                        } else {
                            showError = true
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    // In the preview there's no queue, so we pass a closure that only prints.
    NewOrderView { name, _, _, _, _ in
        print("Saved an order for \(name)")
        return true
    }
}
