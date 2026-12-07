import Foundation

// MARK: - Drinks
// Chapter: Enumerations → Raw Values, Iterating over Enumeration Cases

/// Every drink on the menu. The raw value is the name we show on screen.
/// CaseIterable gives us `Drink.allCases`, which the pickers use to list every drink.
enum Drink: String, CaseIterable, Identifiable {
    case espresso = "Espresso"
    case latte = "Latte"
    case cappucino = "Cappucino"
    case flatWhite = "Flat White"
    case hotChocolate = "Hot Chocolate"

    var id: String { rawValue }

    /// Price for a small drink, before size, milk and extra shots.
    var basePrice: Double {
        switch self {
        case .espresso:
            return 2.50
        case .latte, .cappucino, .flatWhite:
            return 3.75
        case .hotChocolate:
            return 3.25
        }
    }

    // TODO 1 (Control Flow → Switch)
    // Espresso is always served black, so it can't have milk. Every other drink can.
    // Use a switch, like basePrice does above.
    var canHaveMilk: Bool {
        switch self{
        case .espresso:
            return false
        default:
            return true
        }
    }

    // TODO 2 (Control Flow → Switch, compound cases)
    // How long each drink takes to make, in seconds:
    //   espresso 30, latte / cappucino / flat white 90, hot chocolate 60
    var brewSeconds: Int {
        
        switch self{
        case .espresso:
            return 30
        case .latte, .cappucino, .flatWhite:
            return 90
        case .hotChocolate:
            return 60
        }
    }
}

// MARK: - Sizes

/// Each size knows it's own extra cost on top of the drink's base price.
enum DrinkSize: String, CaseIterable, Identifiable {
    case small = "Small"
    case medium = "Meduim"
    case large = "Large"

    var id: String { rawValue }

    var extraCost: Double {
        switch self {
        case .small:
            return 0
        case .medium:
            return 0.50
        case .large:
            return 1.00
        }
    }
}

// MARK: - Milk

enum MilkChoice: String, CaseIterable, Identifiable {
    case noMilk = "No milk"
    case whole = "Whole"
    case oat = "Oat"
    case almond = "Almound"

    var id: String { rawValue }

    /// Plant milks cost extra.
    var extraCost: Double {
        switch self {
        case .oat, .almond:
            return 0.60
        default:
            return 0
        }
    }
}

// MARK: - Promo codes
// Chapter: Enumerations → Initializing from a Raw Value

/// Codes a customer can type in at the till.
/// `PromoCode(rawValue: "STAFF")` gives `.staff`, but `PromoCode(rawValue: "BANANA")` gives nil.
enum PromoCode: String {
    case student = "STUDENT"
    case staff = "STAFF"
    case happyHour = "HAPPYHOUR"
}

// MARK: - Order status
// Chapter: Enumerations → Associated Values

/// Where an order is on its way from the till to the customer.
/// Some cases carry extra information with them. These are called associated values.
enum OrderStatus: Equatable {
    case waiting
    case brewing(barista: String)
    case ready(shelf: Int)
    case collected

    // TODO 3 (Enumerations → Associated Values, Control Flow → Value Bindings)
    // Finish the label so it reads, for example:
    //   .brewing(barista: "Sam")  ->  "Sam is making it"
    //   .ready(shelf: 3)          ->  "Ready on shelf 3"
    // Then delete the `default` case. Why is the switch better without it?
    var label: String {
        
        switch self {
        case .waiting:
            return "Waiting"
        case .collected:
            return "Collected"
        case .brewing(let baristaName):
            return "\(baristaName) is making it"
        case .ready(let shelfNumber):
            return "Ready on shelf \(shelfNumber)"
        //default:
            //return "???"
        }
    }

    /// Used to sort the queue. Smaller numbers go nearer the top of the screen.
    var sortRank: Int {
        switch self {
        case .ready:
            return 0
        case .brewing:
            return 1
        case .waiting:
            return 2
        case .collected:
            return 3
        }
    }
}

// MARK: - Order

struct Order: Identifiable {
    let id = UUID()
    let ticketNumber: Int
    var custmerName: String
    var drink: Drink
    var size: DrinkSize
    var milk: MilkChoice
    var extraShots: Int
    var status: OrderStatus = .waiting

    /// Price of this order. The maths lives in OrderCalculater.swift.
    var total: Double {
        price(of: drink, size: size, milk: milk, extraShots: extraShots)
    }

    /// One line describing the drink, for example "Large Oat Latte + 2 extra shot(s)".
    var summary: String {
        var text = "\(size.rawValue) "
        if milk != .noMilk {
            text += "\(milk.rawValue) "
        }
        text += drink.rawValue
        if extraShots > 0 {
            text += " + \(extraShots) extra shot(s)"
        }
        return text
    }
}
