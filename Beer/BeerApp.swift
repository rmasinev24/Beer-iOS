import SwiftUI
@main struct BeerApp: App {
    var body: some Scene {
        WindowGroup { BeerView().preferredColorScheme(.dark) }
    }
}
