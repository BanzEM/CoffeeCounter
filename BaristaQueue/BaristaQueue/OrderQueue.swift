import Foundation
import Observation

// MARK: - Ticket counter
// Closures → Capturing Values

/// Returns a function that hands out ticket numbers: 100, 101, 102...
/// `count` is a local variable, but it stays alive inside the closure after this function
/// has finished. That's called capturing a value.
func makeTicketCounter(startingAt start: Int) -> () -> Int {
    var count = start
    return {
        let ticket = count
        count += 1
        return ticket
    }
}

// MARK: - Debug log
// Closures → Autoclosures

/// Prints a message to Xcode's console, but only in debug builds.
/// @autoclosure means the caller writes a normal String, debugLog("hi"),
/// but Swift wraps it in a closure, so the string isn't even built unless it's needed.
func debugLog(_ message: @autoclosure () -> String) {
    #if DEBUG
    print("☕️ " + message())
    #endif
}

// MARK: - The queue

/// Keeps track of every order for the day. The screens read from this.
/// Nothing moves untill the barista taps "Next step" on an order.
@Observable
final class OrderQueue {
    var orders: [Order] = []
    var stamps = 0
    var baristaName = "Sam"
    var lastMessage = ""

    private let nextTicket = makeTicketCounter(startingAt: 100)

    // Closures → Escaping Closures
    // Other parts of the app can ask to be told when a drink is ready.
    // Their closures are stored in this array and called LATER, long after onOrderReady
    // has returned. That's why the parameter has to be marked @escaping.
    @ObservationIgnored private var readyHandlers: [(Order) -> Void] = []

    func onOrderReady(_ handler: @escaping (Order) -> Void) {
        readyHandlers.append(handler)
    }

    init() {
        // Trailing closure syntax: the closure goes after the brackets (there are none here).
        onOrderReady { order in
            debugLog("Ticket \(order.ticketNumber) is ready for \(order.custmerName)")
        }

        // [weak self] stops this closure keeping the whole queue alive forever.
        // You'll meet it properly in the Automatic Reference Counting chapter.
        onOrderReady { [weak self] order in
            self?.lastMessage = "\(order.custmerName), your \(order.drink.rawValue) is ready!"
        }
    }

    // MARK: Adding

    /// Returns false if the order wasn't valid.
    @discardableResult
    func add(name: String, drink: Drink, size: DrinkSize, milk: MilkChoice, extraShots: Int) -> Bool {
        guard let order = makeOrder(ticket: nextTicket(), name: name, drink: drink, size: size, milk: milk, extraShots: extraShots) else {
            debugLog("Order rejected for '\(name)'")
            return false
        }
        orders.append(order)
        lastMessage = "Ticket \(order.ticketNumber) recieved for \(order.custmerName)"
        return true
    }

    // MARK: Moving an order along
    // Control Flow → Switch, Enumerations → Associated Values

    /// Moves an order to its next step: waiting → brewing → ready → collected.
    func advance(_ order: Order) {
        // firstIndex(where:) takes a closure. $0 is each order in turn.
        guard let index = orders.firstIndex(where: { $0.id == order.id }) else {
            return
        }

        switch orders[index].status {
        case .waiting:
            orders[index].status = .brewing(barista: baristaName)

        case .brewing:
            // TODO 13
            // Put the order on the first free shelf (see firstFreeShelf in OrderCalculater.swift).
            // Then call every closure in readyHandlers, passing it the updated order.
            
            
            break

        case .ready:
            orders[index].status = .collected
            // TODO 14
            // Give a loyalty stamp with addStamp(to: &stamps).
            // If it returns true, set lastMessage to tell the customer they've earned a free drink.

        case .collected:
            break   // nothing comes after collected
        }
    }

    // MARK: Lists for the screen
    // Closures → Closure Expressions, Shorthand Argument Names, Trailing Closures

    /// The queue in display order: ready first, then brewing, then waiting, then collected.
    /// Within each group, the lowest ticket number comes first.
    var sortedOrders: [Order] {
        orders.sorted(by: { (first: Order, second: Order) -> Bool in
            if first.status.sortRank != second.status.sortRank {
                return first.status.sortRank < second.status.sortRank
            }
            return first.ticketNumber < second.ticketNumber
        })
    }
    // TODO 15 (stretch)
    // The closure above is written the long way, with every type spelled out.
    // Rewrite it as a trailing closure that uses $0 and $1. Does the app still sort the same way?

    // TODO 16
    // Use filter with a closure to return only the orders that are NOT collected.
    var activeOrders: [Order] {
        return orders
    }

    // TODO 17
    // Add up the totals of all COLLECTED orders (customers only pay when they pick up).
    // Try it with filter and then reduce: orders.filter { ... }.reduce(0) { ... }
    var todaysTakings: Double {
        return 0
    }

    /// Every order's total, used for the cheapest and dearest stats.
    var allTotals: [Double] {
        orders.map { $0.total }
    }

    /// How many of `drink` have been ordered today.
    func count(of drink: Drink) -> Int {
        orders.filter { $0.drink == drink }.count
    }
}
