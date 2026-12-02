import SwiftUI

@main
struct BaristaQueueApp: App {
    init() {
        // Runs the self-checks in Checks.swift every time you start the app.
        // Look for the results in Xcode's console (View > Debug Area > Activate Console, or ⇧⌘C).
        #if DEBUG
        runSelfChecks()
        #endif
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
