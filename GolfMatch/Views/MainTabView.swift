import SwiftUI

struct MainTabView: View {
    @EnvironmentObject var appState: AppState
    @State private var selectedTab = 0

    var body: some View {
        if !appState.hasCompletedProfileSetup {
            ProfileSetupView()
                .environmentObject(appState)
        } else {
            TabView(selection: $selectedTab) {
                SwipeView()
                    .tabItem {
                        Image(systemName: "flame.fill")
                        Text("Discover")
                    }
                    .tag(0)

                MatchesListView()
                    .tabItem {
                        Image(systemName: "heart.fill")
                        Text("Matches")
                    }
                    .tag(1)

                ProfileView()
                    .tabItem {
                        Image(systemName: "person.fill")
                        Text("Profile")
                    }
                    .tag(2)
            }
            .tint(.gmGreen)
        }
    }
}

#Preview {
    let appState = AppState()
    appState.hasCompletedProfileSetup = true
    return MainTabView()
        .environmentObject(appState)
}
