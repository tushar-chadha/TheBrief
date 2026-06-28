//
//  RootView.swift
//  the_brief
//
//  Created by tushar on 23/06/26.
//

import SwiftUI

struct RootView: View {
    // @EnvironmentObject lets this view READ AppEnvironment
    // AppEnvironment is created in TheBriefApp and injected
    // into the whole app — RootView just reads it
    // When isAuthenticated changes, this view AUTO re-renders

    @EnvironmentObject var env: AppEnvironment
    var body: some View {
        Group {
            if !env.isAuthenticated {
                MainTabView()
                // HomeView()
            } else {
                // User is not logged in → show Login
                Text("Login coming soon")
            }

        }.task {
            // When RootView appears, check if a session exists
            // from a previous launch — this is session restore
            await env.restoreSession()
        }
    }
}

#Preview {
    RootView().environmentObject(AppEnvironment())

}
