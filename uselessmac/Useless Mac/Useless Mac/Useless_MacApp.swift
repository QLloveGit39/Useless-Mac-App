import SwiftUI

@main
struct useless_macApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .windowStyle(.hiddenTitleBar) // <-- Dán dòng này vào ngay đây
    }
}
