import Foundation

// All the money and maths lives in this file, seperate from the screens.
// Most of it is plain functions, so this is the place to practise the Functions chapter.

// MARK: - Price of one drink
// Functions → Argument Labels, Default Parameter Values

/// Works out the price of one drink.
/// Callers can leave out `extraShotPrice` because it has a default value.
/// Notice the argument label `of`: callers write `price(of: .latte, ...)`, which reads like English.
func price(of drink: Drink, size: DrinkSize, milk: MilkChoice, extraShots: Int, extraShotPrice: Double = 0.70) -> Double {
    var total = drink.basePrice + size.extraCost + milk.extraCost + (Double(extraShots) * extraShotPrice)

    // TODO 4 (Functions → Default Parameter Values)
    // The milk and the extra shots aren't being charged for yet.
    // Add milk.extraCost, plus extraShotPrice for every extra shot.
    // Example: a Large Oat Latte with 1 extra shot is 3.75 + 1.00 + 0.60 + 0.70 = 6.05
    // (Xcode is showing a warning on `var total`. Read it. It goes away once you finish this.)

    return total
}

// MARK: - Adding up
// Functions → Variadic Parameters, Control Flow → For-In Loops

// TODO 5
// The `...` means callers can pass any number of Doubles: sumOf(1.50, 2.00, 0.25)
// Inside the function, `prices` is an array of Double.
// Use a for-in loop to add them all up and return the total. sumOf() with nothing should be 0.
func sumOf(_ prices: Double...) -> Double {
    
    var sumTotal = 0.0
    
    
    for price in prices {
        
        sumTotal += price
        
    }
    return sumTotal
}

// MARK: - Cheapest and dearest
// Functions → Functions with Multiple Return Values, Optional Tuple Return Types

// TODO 6
// Return the cheapest and the most expensive value in `totals`, as a tuple.
// If `totals` is empty there's no answer, so return nil (that's why the return type ends in `?`).
// Don't use .min() or .max(). Write the loop yourself.
func priceRange(of totals: [Double]) -> (cheapest: Double, dearest: Double)? {
    
    
    if totals.isEmpty{
        return nil
    }
    
    var minimum = totals[0]
    var maximum = totals[0]
    
    
    for total in totals {
        if  total > maximum {
            maximum = total
        }
        
        if total  < minimum {
            minimum = total
        }
    }
    
    return(minimum, maximum)
   
}

// MARK: - Loyalty card
// Functions → In-Out Parameters

/// Every collected drink earns a stamp. 10 stamps gets a free drink.
/// `stamps` is inout, so changing it here changes the caller's variable as well.
/// The caller has to put & in front: addStamp(to: &stamps)
/// Returns true when the customer has just earned a free drink.
func addStamp(to stamps: inout Int) -> Bool {
    // TODO 7
    // Add one stamp. If that makes 10, reset stamps to 0 and return true.
    // Otherwise return false.
    
    var temporaryStamps = stamps
    
    
    if temporaryStamps > 10 {
        
        temporaryStamps += 1
    }
    
    if temporaryStamps == 10{
        
        temporaryStamps = 0
        return true
    } else{
        
        return false
    }
}

// MARK: - Discounts
// Functions → Function Types as Return Types, Nested Functions
// Enumerations → Initializing from a Raw Value

/// Turns whatever the customer typed into a function that applies their discount.
/// The caller doesn't need to know HOW each discount works. It calls the function it gets back:
///     let applyDiscount = discountRule(for: "student")
///     applyDiscount(10.00)   // 9.00
func discountRule(for typedCode: String) -> (Double) -> Double {
    func noDiscount(_ price: Double) -> Double {
        return price
    }

    func studentDiscount(_ price: Double) -> Double {
        return price * 0.90   // 10% off
    }

    // TODO 8
    // STAFF gets 50% off.
    // HAPPYHOUR takes 1.00 off the price, but the price must never go below 0.
    // Write a nested function for each one (like studentDiscount above), then return them in the switch below.
    
    func staffDiscount(_ price: Double) -> Double {
        return price * 0.50
    }
    
    func happyHour(_ price: Double) -> Double{
        
        var newPrice = price
        
        if newPrice >= 1.00{
           newPrice = price - 1.00
        }
        
      return newPrice
    }

    let cleanedCode = typedCode.trimmingCharacters(in: .whitespaces).uppercased()

    // PromoCode(rawValue:) gives back an optional. Why can't it just give back a PromoCode?
    guard let code = PromoCode(rawValue: cleanedCode) else {
        return noDiscount
    }

    switch code {
    case .student:
        return studentDiscount
    case .staff:
        return staffDiscount
    case .happyHour:
        return happyHour
//    default:
//        return noDiscount
    }
}

// MARK: - Greeting
// Control Flow → Switch, Interval Matching

/// What the app says to the barista, depending on the hour of the day (0 to 23).
func greeting(forHour hour: Int) -> String {
    switch hour {
    case 5..<12:
        return "Good morning"
    case 12..<17:
        return "Good afternoon"
    // TODO 9
    // From 17:00 up to (but not including) 22:00 it should say "Good evening".
    case 17..<22:
        return "Good evening"
    default:
        return "Hello"
    }
}

// MARK: - Barista notes
// Control Flow → Switch with Tuples, Value Bindings, Where

/// A little note the barista writes on the cup.
func baristaNote(for order: Order) -> String {
    switch (order.drink, order.size, order.extraShots) {
    case (.espresso, .large, _):
        return "Big espresso energy!"
    case (_, _, let shots) where shots >= 3:
        return "\(shots) extra shots... are you okay?"
    // TODO 10
    // Any SMALL HOT CHOCOLATE should get the note "Perfect for little ones".
    // Think about where your new case goes. Does the order of the cases matter?
        
    case (.hotChocolate, .small, _):
        return "Perfect for little ones"
        
    default:
        return "Enjoy!"
    }
}

// MARK: - Making a new order
// Control Flow → Early Exit (guard)

/// Builds an Order from what was typed on the New Order screen.
/// Returns nil if something is wrong, so the screen can show a message.
func makeOrder(ticket: Int, name: String, drink: Drink, size: DrinkSize, milk: MilkChoice, extraShots: Int) -> Order? {
    let cleanName = name.trimmingCharacters(in: .whitespaces)
    guard !cleanName.isEmpty else {
        return nil
    }

    // TODO 11
    // Add two more guard statements:
    //   - extraShots must be from 0 to 4 (a range like 0...4 has a .contains method)
    //   - a drink that can't have milk (see TODO 1) must have milk set to .noMilk
    let range = 0...4
    guard range.contains(extraShots)else{
        return nil
    }
    
//    guard drink == .espresso && drink.canHaveMilk == false else {
//        return nil
//    }

    return Order(ticketNumber: ticket, custmerName: cleanName, drink: drink, size: size, milk: milk, extraShots: extraShots)
}

// MARK: - Wait time
// Control Flow → For-In Loops, Continue, Break

/// Roughly how many seconds until the order with this ticket number is ready.
/// It adds up the brew time of every unfinished order up to and including this one.
/// `orders` must already be in queue order.
func calcualteWaitTime(for ticket: Int, in orders: [Order]) -> Int {
    var seconds = 0
    for order in orders {
        if order.status == .collected {
            continue   // already gone, so it isn't holding anyone up
        }

        // TODO 12
        // Orders that are already ready aren't holding anyone up either. Skip those too.
        // Careful: .ready has an associated value, so `order.status == .ready` won't work.
        // `if case .ready = order.status` matches a ready order on any shelf.
        
        if case .ready(_) = order.status {
            continue
        }

        seconds += order.drink.brewSeconds
        if order.ticketNumber == ticket {
            break      // we've reached our own order, so stop counting
        }
    }
    return seconds
}

// MARK: - Pickup shelf
// Control Flow → While Loops
// (This one is finished. Read it and work out what it does before you use it in TODO 13.)

/// Finds the lowest-numbered shelf, starting at 1, that no ready order is sitting on.
func firstFreeShelf(in orders: [Order]) -> Int {
    var takenShelves: [Int] = []
    for order in orders {
        if case .ready(let shelf) = order.status {
            takenShelves.append(shelf)
        }
    }

    var shelf = 1
    while takenShelves.contains(shelf) {
        shelf += 1
    }
    return shelf
}
