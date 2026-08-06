import SwiftUI
import RetroTheme

@main
struct RetroUIExampleApp: App {
    var body: some Scene {
        WindowGroup {
            ComponentCatalogView()
                .retroTheme(.retinaClassic)
        }
    }
}
