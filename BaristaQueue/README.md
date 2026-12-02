# Coffee Counter Part 2: Barista Queue

The till from Part 1 now sends orders to the coffee machine. **Barista Queue** is the app the
barista uses to see who's waiting, make the drinks and hand them over.

Another developer started building it and then got moved to a different project. Their code
**builds and runs**, but about half of it isn't finished, and they were a terrible speller.
You're taking over their code.

That's normal work for a developer. Most of the time you're reading someone else's code before
you write any of your own. So **read first**. Before you change a file, scroll through it and work
out what each part does.

Everything you need is in these four chapters of *The Swift Programming Language*:

- [Control Flow](https://docs.swift.org/latest/documentation/the-swift-programming-language/controlflow)
- [Functions](https://docs.swift.org/latest/documentation/the-swift-programming-language/functions)
- [Closures](https://docs.swift.org/latest/documentation/the-swift-programming-language/closures)
- [Enumerations](https://docs.swift.org/latest/documentation/the-swift-programming-language/enumerations)

## Setup

1. Open `BaristaQueue.xcodeproj` in **Xcode 16 or newer**.
2. Pick any iPhone simulator at the top of the window.
3. Press **⌘R** to run. It should build (you'll see a yellow warning, which is a clue) and the app opens.
4. Open the console with **⇧⌘C**. You'll see the **self-checks**: one line per TODO, ✅ or ❌.

## How the app works

1. Tap **+** to take an order: name, drink, size, milk, extra shots and an optional promo code.
2. The order appears in the **Queue**. Each order has a **Next step** button that moves it along:
   **Waiting → Brewing → Ready (on a shelf) → Collected**
3. When a drink is collected, the customer earns a loyalty stamp. 10 stamps gets a free drink.
4. **Today's stats** shows the money taken, the cheapest and dearest orders, and how many of each drink were ordered.

## A map of the code

| File | What's in it | Main chapter |
|---|---|---|
| `Models.swift` | The menu (`Drink`, `DrinkSize`, `MilkChoice`), `PromoCode`, `OrderStatus` and the `Order` struct | Enumerations |
| `OrderCalculater.swift` | Prices, discounts, greetings, wait times. All plain functions | Functions, Control Flow |
| `OrderQueue.swift` | The list of orders and the code that moves them along | Closures |
| `ContentView.swift` | The main screen and `OrderRow` | (SwiftUI) |
| `NewOrderView.swift` | The "New order" form | (SwiftUI) |
| `Checks.swift` | The self-checks. **Don't edit this one** | |
| `BaristaQueueApp.swift` | Starts the app | |

**Tip:** Hold **⌘** and click any name (like `price` or `OrderStatus`) to jump to where it's defined.
Hold **⌥ Option** and click a name to see its type and its `///` documentation comment.

## Level 1: read the code (no typing yet)

Answer these in a notes file. They make every later task easier.

1. List every `enum` in the project. Which ones have **raw values**? Which one has **associated values**?
2. In `price(of:size:milk:extraShots:extraShotPrice:)`, which parameter has a **default value**? Find a place that calls `price` without it.
3. `makeTicketCounter` returns `() -> Int`. In plain English, what is that? Where does the variable `count` live after the function has finished?
4. Why does `onOrderReady` need `@escaping`, when the closure passed to `orders.sorted(by:)` doesn't?
5. Read `firstFreeShelf`. If orders are ready on shelves 1, 2 and 4, what does it return? Why does it use a `while` loop and not a `for` loop?
6. `ContentView` gives `OrderRow` a closure for its **Next step** button. Why doesn't `OrderRow` call `queue.advance` itself?

## Level 2: finish the TODOs

Search the project for `TODO` (⇧⌘F). There are **18**. Each one says which part of which chapter it's about.
They're roughly in order of difficulty, but some depend on earlier ones (TODO 12 needs TODO 2, for example).

After each one, run the app (⌘R) and check the console. Your goal is **all checks passing**.
TODO 15 and TODO 18 have no self-check, so test them by using the app.

| # | File | What to do | Chapter |
|---|---|---|---|
| 1 | Models | `canHaveMilk` | Control Flow → Switch |
| 2 | Models | `brewSeconds` | Control Flow → Switch (compound cases) |
| 3 | Models | `OrderStatus.label` | Enumerations → Associated Values |
| 4 | OrderCalculater | Charge for milk and extra shots | Functions → Default Parameter Values |
| 5 | OrderCalculater | `sumOf` | Functions → Variadic Parameters |
| 6 | OrderCalculater | `priceRange` | Functions → Optional Tuple Return Types |
| 7 | OrderCalculater | `addStamp` | Functions → In-Out Parameters |
| 8 | OrderCalculater | STAFF and HAPPYHOUR discounts | Functions → Function Types, Nested Functions |
| 9 | OrderCalculater | "Good evening" | Control Flow → Interval Matching |
| 10 | OrderCalculater | Note for a small hot chocolate | Control Flow → Tuples |
| 11 | OrderCalculater | Two more `guard`s | Control Flow → Early Exit |
| 12 | OrderCalculater | Skip ready orders in the wait time | Control Flow → Continue |
| 13 | OrderQueue | Brewing → Ready, then call the ready handlers | Enumerations + Closures |
| 14 | OrderQueue | Give a loyalty stamp | Functions → In-Out Parameters |
| 15 | OrderQueue | Shorten the sort closure *(stretch)* | Closures → Shorthand Argument Names |
| 16 | OrderQueue | `activeOrders` with `filter` | Closures → Trailing Closures |
| 17 | OrderQueue | `todaysTakings` with `filter` + `reduce` | Closures |
| 18 | ContentView | A colour for each status | Enumerations → Matching with Switch |

## Level 3: fix the spelling

The last developer left **15 spelling mistakes**. Some are on screen, some are in comments, and
some are in the **names** of things (types, cases, properties, functions, a file).

- **Comments and on-screen text:** just fix them.
- **Names used in more than one place:** don't fix them by hand, one file at a time. Right-click the
  name, choose **Refactor → Rename…**, and Xcode changes every use at once. Build and run afterwards
  to make sure everything still works.
- **The file name:** click it in the Project navigator and press Return to rename it.

Careful: some of the mistakes are **raw values**. Before you change a raw value, search for
`rawValue` and check what else depends on it. Here it's safe. Which enum's raw values would be
dangerous to change, and why?

## Bonus (if you're flying)

- The promo code changes the price on the New Order screen, but it isn't **saved** with the order,
  so the queue shows the full price. Fix that.
- Type a blank name and tap Save, then fill it in and save again. Look at the ticket numbers.
  One got skipped. Why? (Hint: `nextTicket()` is called before we know the order is valid.)
- Show the wait time as `1 min 30 sec` instead of `90 sec`. Write a function for it.
- Read about **recursive enumerations** (`indirect`) at the end of the Enumerations chapter.
  Could you describe a "combo deal", like *a latte AND a muffin, with 10% off*, with one?

## Stuck?

- `HINTS.md` gives a nudge for each TODO without giving the answer away.
- `SOLUTIONS.md` has worked answers. Have a proper go before you open it.
