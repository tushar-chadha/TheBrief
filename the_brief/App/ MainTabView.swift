import SwiftUI

struct MainTabView: View {

    // @State owns this value — MainTabView created it
    // It tracks which tab is currently selected
    // When this changes, TabView re-renders automatically
    @State private var selectedTab: Int = 0

    var body: some View {

        // TabView is SwiftUI's container for tab-based navigation
        // selection: binds to selectedTab
        // $ means two-way binding — TabView can READ
        // and WRITE selectedTab when user taps a tab
        TabView(selection: $selectedTab) {

            // Tab 1 — Feed
            // NavigationStack gives this tab its own
            // independent navigation history
            NavigationStack {
                Text("The Brief")
                    .font(.displayLarge)
                    .foregroundStyle(Color.economistRed)
            }
            .tabItem {
                Label("Feed", systemImage: "house.fill")
            }.tag(0)
            // .tabItem defines what appears in the bottom bar

            // .tag connects this tab to selectedTab value
            // when selectedTab == 0, this tab is shown

            // Tab 2 — Bookmarks
            NavigationStack {
                Text("Bookmarks coming soon")
            }
            .tabItem {
                Label("Bookmarks", systemImage: "bookmark")
            }
            .tag(1)
            // Tab 3 — History
            NavigationStack {
                Text("History coming soon")
            }
            .tabItem {
                Label("History", systemImage: "clock")
            }
            .tag(2)

        }
    }
}

#Preview {
    MainTabView()
}
