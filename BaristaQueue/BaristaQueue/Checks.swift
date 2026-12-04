import Foundation

// SELF-CHECKS
// These run every time you start the app in the simulator and print their results in
// Xcode's console (⇧⌘C). Each line tells you whether a TODO works yet.
//
// Please don't edit the checks to make them pass. Change the app's code instead.
// (If you rename something with Refactor > Rename, Xcode will update this file too. That's fine.)

func runSelfChecks() {
    print("\n========== Barista Queue self-checks ==========")

    var passed = 0
    var failed = 0

    // A nested function that captures `passed` and `failed` from the function around it.
    func check(_ name: String, _ condition: Bool, _ detail: @autoclosure () -> String = "") {
        if condition {
            passed += 1
            print("✅ \(name)")
        } else {
            failed += 1
            print("❌ \(name)   \(detail())")
        }
    }

    func same(_ a: Double, _ b: Double) -> Bool {
        abs(a - b) < 0.001
    }

    // TODO 1
    check("TODO 1  canHaveMilk",
          !Drink.espresso.canHaveMilk && Drink.latte.canHaveMilk && Drink.hotChocolate.canHaveMilk,
          "espresso should be false, every other drink true")

    // TODO 2
    let brewTimes = Drink.allCases.map { $0.brewSeconds }
    check("TODO 2  brewSeconds",
          brewTimes == [30, 90, 90, 90, 60],
          "expected [30, 90, 90, 90, 60] but got \(brewTimes)")

    // TODO 3
    let brewingLabel = OrderStatus.brewing(barista: "Sam").label
    let readyLabel = OrderStatus.ready(shelf: 3).label
    check("TODO 3  status labels",
          brewingLabel == "Sam is making it" && readyLabel == "Ready on shelf 3",
          "got \"\(brewingLabel)\" and \"\(readyLabel)\"")

    // TODO 4
    let bigLatte = price(of: .latte, size: .large, milk: .oat, extraShots: 1)
    let plainEspresso = price(of: .espresso, size: .small, milk: .noMilk, extraShots: 0)
    check("TODO 4  price(of:...)",
          same(bigLatte, 6.05) && same(plainEspresso, 2.50),
          "large oat latte + 1 shot should be 6.05, got \(bigLatte)")

    // TODO 5
    let sum = sumOf(1.50, 2.00, 0.25)
    check("TODO 5  sumOf",
          same(sum, 3.75) && same(sumOf(), 0),
          "sumOf(1.50, 2.00, 0.25) should be 3.75, got \(sum)")

    // TODO 6
    let range = priceRange(of: [4.00, 2.50, 6.05])
    check("TODO 6  priceRange",
          priceRange(of: []) == nil && range?.cheapest == 2.50 && range?.dearest == 6.05,
          "expected (2.5, 6.05) and nil for an empty array, got \(String(describing: range))")

    // TODO 7
    var card = 8
    let first = addStamp(to: &card)    // 8 -> 9, no free drink yet
    let afterFirst = card
    let second = addStamp(to: &card)   // 9 -> 10, free drink! back to 0
    check("TODO 7  addStamp",
          first == false && afterFirst == 9 && second == true && card == 0,
          "starting at 8: expected false/9 then true/0, got \(first)/\(afterFirst) then \(second)/\(card)")

    // TODO 8
    let staff = discountRule(for: "staff")(10)
    let happy = discountRule(for: "HappyHour")(5)
    let happyCheap = discountRule(for: "HAPPYHOUR")(0.50)
    let student = discountRule(for: " student ")(10)
    let nonsense = discountRule(for: "BANANA")(10)
    check("TODO 8  discountRule",
          same(staff, 5) && same(happy, 4) && same(happyCheap, 0) && same(student, 9) && same(nonsense, 10),
          "staff 10->\(staff) (want 5), happy hour 5->\(happy) (want 4), happy hour 0.50->\(happyCheap) (want 0)")

    // TODO 9
    check("TODO 9  greeting",
          greeting(forHour: 17) == "Good evening" && greeting(forHour: 21) == "Good evening"
            && greeting(forHour: 22) == "Hello" && greeting(forHour: 9) == "Good morning",
          "17:00 gave \"\(greeting(forHour: 17))\", 22:00 gave \"\(greeting(forHour: 22))\"")

    // TODO 10
    let kidsDrink = Order(ticketNumber: 1, custmerName: "Ava", drink: .hotChocolate, size: .small, milk: .whole, extraShots: 0)
    let bigChoc = Order(ticketNumber: 2, custmerName: "Ben", drink: .hotChocolate, size: .large, milk: .whole, extraShots: 0)
    check("TODO 10 baristaNote",
          baristaNote(for: kidsDrink) == "Perfect for little ones" && baristaNote(for: bigChoc) == "Enjoy!",
          "small hot chocolate got \"\(baristaNote(for: kidsDrink))\"")

    // TODO 11
    let tooManyShots = makeOrder(ticket: 1, name: "Cal", drink: .latte, size: .small, milk: .whole, extraShots: 5)
    let milkyEspresso = makeOrder(ticket: 2, name: "Dee", drink: .espresso, size: .small, milk: .oat, extraShots: 0)
    let fine = makeOrder(ticket: 3, name: "Eli", drink: .espresso, size: .small, milk: .noMilk, extraShots: 4)
    check("TODO 11 makeOrder guards",
          tooManyShots == nil && milkyEspresso == nil && fine != nil,
          "5 shots should be nil, espresso with oat milk should be nil, espresso with 4 shots should work")

    // TODO 12 (needs TODO 2 done first)
    let line = [
        Order(ticketNumber: 1, custmerName: "Fay", drink: .latte, size: .small, milk: .whole, extraShots: 0, status: .ready(shelf: 1)),
        Order(ticketNumber: 2, custmerName: "Gus", drink: .latte, size: .small, milk: .whole, extraShots: 0),
        Order(ticketNumber: 3, custmerName: "Hal", drink: .espresso, size: .small, milk: .noMilk, extraShots: 0)
    ]
    let wait = calcualteWaitTime(for: 3, in: line)
    check("TODO 12 wait time skips ready orders",
          wait == 120,
          "expected 90 + 30 = 120 seconds, got \(wait)")

    // TODO 13, 14, 16, 17 use a real queue
    let queue = OrderQueue()
    queue.add(name: "Ivy", drink: .latte, size: .medium, milk: .whole, extraShots: 0)
    queue.add(name: "Jo", drink: .espresso, size: .small, milk: .noMilk, extraShots: 0)
    guard queue.orders.count == 2 else {
        print("❌ Couldn't add two simple orders to the queue, so the last checks were skipped. Look at makeOrder.")
        return
    }
    let ivy = queue.orders[0]
    queue.advance(ivy)   // waiting -> brewing
    queue.advance(ivy)   // brewing -> ready
    let ivyStatus = queue.orders[0].status
    check("TODO 13 brewing -> ready on shelf 1",
          ivyStatus == .ready(shelf: 1),
          "status was \(ivyStatus)")

    queue.advance(ivy)   // ready -> collected
    check("TODO 14 a stamp for each collected drink",
          queue.stamps == 1,
          "stamps should be 1, got \(queue.stamps)")

    check("TODO 16 activeOrders",
          queue.activeOrders.count == 1 && queue.activeOrders.first?.custmerName == "Jo",
          "expected only Jo's order, got \(queue.activeOrders.map { $0.custmerName })")

    let expectedTakings = queue.orders[0].total
    check("TODO 17 todaysTakings",
          same(queue.todaysTakings, expectedTakings) && expectedTakings > 0,
          "expected \(expectedTakings) (Ivy's collected latte), got \(queue.todaysTakings)")

    print("------------------------------------------------")
    print("\(passed) of \(passed + failed) checks passing")
    if failed == 0 {
        print("🎉 Everything passes. Now check the app itself still behaves (and look for spelling mistakes!)")
    }
    print("================================================\n")
}
