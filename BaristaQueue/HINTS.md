# Hints

Each hint nudges you in the right direction without giving the answer away.
The chapter name in brackets tells you which part of the Swift book to reread.

## Level 2: TODOs

1. **canHaveMilk.** You only need two cases: `.espresso`, and everything else. What's the word
   for "everything else" in a switch? (Control Flow → Switch)
2. **brewSeconds.** One `case` can match several values if you separate them with commas.
   `basePrice` already does this. (Control Flow → Compound Cases)
3. **label.** `case .brewing(let barista):` pulls the associated value out into a constant you can
   use. Once every case is handled, `default` isn't needed. Delete it and see what the compiler
   says if you then forget a case. That's why it's better without it. (Enumerations → Associated Values)
4. **price.** For the shots, the number of shots is an `Int` and the price is a `Double`. Swift won't
   multiply them together until they're the same type. (Functions → Default Parameter Values;
   remember The Basics → Numeric Type Conversion from Part 1)
5. **sumOf.** Start with `var total = 0.0`, loop with `for price in prices`, return `total`.
   (Functions → Variadic Parameters)
6. **priceRange.** Use `guard` to return `nil` first if the array is empty. Then start `cheapest` and
   `dearest` as the first value and loop through the rest. A tuple with labels is written
   `(cheapest: a, dearest: b)`. (Functions → Optional Tuple Return Types)
7. **addStamp.** Because `stamps` is `inout`, `stamps += 1` changes the caller's variable as well.
   (Functions → In-Out Parameters)
8. **discountRule.** Copy the shape of `studentDiscount`. For "never below 0", look up `max(_:_:)`.
   Then split `case .staff, .happyHour:` into two cases. (Functions → Nested Functions, Function Types as Return Types)
9. **greeting.** `17..<22` is a half-open range: it includes 17 and stops before 22.
   (Control Flow → Interval Matching; Basic Operators → Range Operators)
10. **baristaNote.** `_` means "I don't care about this part of the tuple." The first matching case wins,
    so the order matters. What happens to a small hot chocolate with 3 extra shots? (Control Flow → Tuples)
11. **makeOrder.** `guard condition else { return nil }`. The guard states what MUST be true for
    the code to carry on. (Control Flow → Early Exit)
12. **Wait time.** `if case .ready = order.status { continue }`. (Control Flow → Continue; Enumerations → Associated Values)
13. **Brewing → Ready.** Two steps. First set `orders[index].status` to `.ready(shelf: ...)` using
    `firstFreeShelf(in: orders)`. Then loop over `readyHandlers`. Each one is a function, so call it
    like a function: `handler(orders[index])`. Why pass `orders[index]` and not `order`?
    (Closures → Escaping Closures)
14. **Stamp.** `if addStamp(to: &stamps) { ... }`. The `&` is required. Try leaving it out to see the error.
    (Functions → In-Out Parameters)
15. **Sort closure.** You can remove the parameter types, the return type, the `in`, and the
    `(by: ...)` brackets, one step at a time. Build after each step. (Closures → Closure Expressions, all the way down to Shorthand Argument Names)
16. **activeOrders.** `orders.filter { ... }` keeps an item when the closure returns `true`.
    (Closures → Trailing Closures)
17. **todaysTakings.** `reduce(0) { total, order in total + order.total }`, or even shorter with `$0` and `$1`.
    `reduce` starts with the first value you give it, then keeps combining. (Closures)
18. **statusColour.** A switch with four cases, each returning a `Color`.
    (Enumerations → Matching Enumeration Values with a Switch Statement)

## Level 3: spelling

- 8 are on-screen text only: 5 on the New Order screen (open every picker!) and 3 on the main
  screen (one only shows after you add an order).
- 3 are in comments.
- 2 are in **names** used in more than one file. Use Refactor → Rename for those.
- 1 is a file name.
- 1 is hiding in the menu. It's a name *and* it's on screen, so it needs fixing twice.
- If you rename the `Drink` case, there's still a comment in `Models.swift` that spells it the old way.
