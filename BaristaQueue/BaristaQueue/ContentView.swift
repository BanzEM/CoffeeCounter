import SwiftUI

struct ContentView: View {
    @State private var queue = OrderQueue()
    @State private var showingNewOrder = false

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Text("\(greeting(forHour: currentHour)), \(queue.baristaName)!")
                        .font(.headline)
                    if !queue.lastMessage.isEmpty {
                        Text(queue.lastMessage)
                            .foregroundStyle(.secondary)
                    }
                    Text("Loyalty stamps: \(queue.stamps) / 10")
                        .foregroundStyle(.secondary)
                }

                Section("Queue") {
                    if queue.activeOrders.isEmpty {
                        Text("No orders waiting. Tap + to add one.")
                            .foregroundStyle(.secondary)
                    }

                    // `orders` is a local constant so the whole list is sorted once, not once per row.
                    let orders = queue.sortedOrders
                    ForEach(orders) { order in
                        // The last argument is a trailing closure. OrderRow doesn't know what
                        // "next step" means. It just calls whatever closure we hand it.
                        OrderRow(order: order, waitSeconds: calcualteWaitTime(for: order.ticketNumber, in: orders)) {
                            queue.advance(order)
                        }
                    }
                }

                Section("Todays stats") {
                    statRow("Takings", queue.todaysTakings)

                    if let range = priceRange(of: queue.allTotals) {
                        statRow("Cheapest order", range.cheapest)
                        statRow("Most expensive order", range.dearest)
                    } else {
                        Text("No prices yet")
                            .foregroundStyle(.secondary)
                    }

                    ForEach(Drink.allCases) { drink in
                        HStack {
                            Text(drink.rawValue)
                            Spacer()
                            Text("\(queue.count(of: drink))")
                                .monospacedDigit()
                        }
                    }
                }
            }
            .navigationTitle("Barista Que")
            .toolbar {
                Button {
                    showingNewOrder = true
                } label: {
                    Image(systemName: "plus")
                }
            }
            .sheet(isPresented: $showingNewOrder) {
                // Another trailing closure, this time with five parameters.
                // NewOrderView calls it when the barista taps Save.
                NewOrderView { name, drink, size, milk, shots in
                    queue.add(name: name, drink: drink, size: size, milk: milk, extraShots: shots)
                }
            }
        }
    }

    var currentHour: Int {
        Calendar.current.component(.hour, from: Date())
    }

    func statRow(_ title: String, _ amount: Double) -> some View {
        HStack {
            Text(title)
            Spacer()
            Text(amount, format: .currency(code: "USD"))
        }
    }
}

/// One order in the queue.
struct OrderRow: View {
    let order: Order
    let waitSeconds: Int
    let onNextStep: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text("#\(order.ticketNumber)")
                    .font(.headline.monospacedDigit())
                Text(order.custmerName)
                    .font(.headline)
                Spacer()
                Text(order.total, format: .currency(code: "USD"))
            }

            Text(order.summary)

            Text(baristaNote(for: order))
                .font(.caption)
                .italic()
                .foregroundStyle(.secondary)

            HStack {
                Text(order.status.label)
                    .foregroundStyle(statusColour)
                if order.status == .waiting {
                    Text("· about \(waitSeconds) sec")
                        .foregroundStyle(.secondary)
                }
                Spacer()
                if order.status != .collected {
                    Button("Next step", action: onNextStep)
                        .buttonStyle(.bordered)
                }
            }
            .font(.subheadline)
        }
        .padding(.vertical, 4)
    }

    // TODO 18 (Control Flow → Switch, Enumerations → Matching with a Switch Statement)
    // Give each status its own colour:
    //   waiting = .orange, brewing = .blue, ready = .green, collected = .gray
    // You don't need the associated values here, so `case .brewing:` is enough.
    var statusColour: Color {
        return .primary
    }
}

#Preview {
    ContentView()
}
