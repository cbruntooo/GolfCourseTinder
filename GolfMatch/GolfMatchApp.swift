import SwiftUI

@main
struct GolfMatchApp: App {
    @StateObject private var appState = AppState()

    var body: some Scene {
        WindowGroup {
            if appState.isLoggedIn {
                MainTabView()
                    .environmentObject(appState)
            } else {
                WelcomeView()
                    .environmentObject(appState)
            }
        }
    }
}

class AppState: ObservableObject {
    @Published var isLoggedIn = false
    @Published var hasCompletedProfileSetup = false
    @Published var currentUser: GolferProfile = MockData.currentUser
}
